include "root" {
  path = find_in_parent_folders("root.hcl")
}

locals {
  mikrotik_hostname = "10.10.0.1"
  shared_locals     = read_terragrunt_config(find_in_parent_folders("locals.hcl")).locals
}

terraform {
  source = find_in_parent_folders("modules/mikrotik-base")
}

inputs = {
  mikrotik_hostname = "https://${local.mikrotik_hostname}"
  mikrotik_username = get_env("MIKROTIK_USERNAME")
  mikrotik_password = get_env("MIKROTIK_PASSWORD")
  mikrotik_insecure = true

  # Ships to the VictoriaLogs syslog receiver.
  syslog_remote = "10.10.0.92"

  tls_certificate         = "router.crt_0"
  certificate_common_name = local.mikrotik_hostname
  hostname                = "Router"
  timezone                = local.shared_locals.timezone
  ntp_servers             = [local.shared_locals.cloudflare_ntp]

  # Backup spanning tree root behind the CRS326 (0x1000).
  bridge_priority = "0x2000"

  vlans = local.shared_locals.vlans
  ethernet_interfaces = {
    "ether1" = { comment = "Vectra Uplink", bridge_port = false }
    # LTE uplink retired; WAN failover may come back as a separate change.
    # "ether2" = { comment = "LTE Uplink", bridge_port = false }
    "ether2" = { comment = "Qidi-Q2", untagged = local.shared_locals.vlans.IoT.name }
    "ether3" = { comment = "SLZB", untagged = local.shared_locals.vlans.Servers.name }
    "ether4" = { comment = "RIPE Atlas Probe", untagged = local.shared_locals.vlans.DMZ.name }
    "ether5" = {
      comment  = "TV-Living-Room",
      untagged = local.shared_locals.vlans.IoT.name
      tagged   = [local.shared_locals.vlans.Servers.name, local.shared_locals.vlans.Trusted.name]
    }
    "ether6" = {
      # Pi wedged with link up for 2 days (RX dead, TX alive); only a PoE cycle
      # recovered it. 5m gives it time to boot before the watchdog fires again.
      comment                  = "pi-nut"
      untagged                 = local.shared_locals.vlans.Servers.name
      power_cycle_ping_address = "10.10.0.10"
      power_cycle_ping_timeout = "5m"
    }
    "ether7" = {
      # APC AP7920 PDU (mgmt NIC is untagged-only, AOS v3)
      comment  = "EMG / APC-PDU",
      untagged = local.shared_locals.vlans.Servers.name
      tagged   = [local.shared_locals.vlans.Trusted.name, local.shared_locals.vlans.Guest.name, local.shared_locals.vlans.IoT.name]
    }
    "ether8" = {
      comment  = "Access Point",
      untagged = local.shared_locals.vlans.Servers.name
      tagged   = [local.shared_locals.vlans.Trusted.name, local.shared_locals.vlans.Guest.name, local.shared_locals.vlans.IoT.name]
    }
    "sfp-sfpplus1" = { comment = "CRS326 Downlink", tagged = local.shared_locals.all_vlans }
  }

  # BGP Configuration
  bgp_enabled = true
  bgp_instance = {
    name      = "bgp-instance-1"
    as        = 64513
    router_id = "10.10.0.1"
  }
  bgp_peer_connections = {
    "crs326" = {
      name             = "CRS326_UPLINK"
      local_address    = "10.10.0.1"
      remote_address   = "10.10.0.2"
      remote_as        = 64514
      address_families = "ip"
      multihop         = true
      # RB5009 holds the WAN uplink, so it originates the default here.
      # Without this the session carried no prefixes toward the switch at all.
      default_originate = "always"
    }
  }
  bgp_k8s_peers = local.shared_locals.bgp_k8s_peers
  bgp_k8s_asn   = local.shared_locals.bgp_asn_k8s

  # DHCP Client Configuration
  dhcp_clients = {
    "vectra" = {
      interface         = "ether1"
      comment           = "Vectra DHCP Client"
      dhcp_options      = "hostname,clientid"
      use_peer_dns      = false
      use_peer_ntp      = false
      add_default_route = "yes"
    }
    # "lte" = {
    #   interface             = "ether2"
    #   comment               = "LTE DHCP Client"
    #   dhcp_options          = "hostname,clientid"
    #   use_peer_dns          = false
    #   use_peer_ntp          = false
    #   failover_probe_target = "9.9.9.9"
    #   failover_distance     = 2
    # }
  }
}
