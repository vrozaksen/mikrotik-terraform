locals {
  timezone       = "Europe/Warsaw"
  cloudflare_ntp = "time.cloudflare.com"

  # BGP Configuration (shared)
  bgp_asn_k8s = 64515
  bgp_k8s_peers = {
    "k8s-cp-1" = { ip = "10.10.0.15/32" },
    "k8s-cp-2" = { ip = "10.10.0.16/32" },
    "k8s-cp-3" = { ip = "10.10.0.17/32" },
    "k8s-w-1"  = { ip = "10.10.0.21/32" },
    "k8s-w-2"  = { ip = "10.10.0.22/32" },
    "k8s-w-3"  = { ip = "10.10.0.23/32" },
  }

  upstream_dns = ["9.9.9.9", "149.112.112.112"]
  # Firebog https://firebog.net/
  adlists = {
    "PolishFiltersTeam_KADhosts" = { url = "https://raw.githubusercontent.com/PolishFiltersTeam/KADhosts/master/KADhosts.txt" }
    "FadeMind_Spam"              = { url = "https://raw.githubusercontent.com/FadeMind/hosts.extras/master/add.Spam/hosts" }
    "AdAway"                     = { url = "https://adaway.org/hosts.txt" }
    "Anudeep"                    = { url = "https://raw.githubusercontent.com/anudeepND/blacklist/master/adservers.txt" }
    "PeterLowe"                  = { url = "https://pgl.yoyo.org/adservers/serverlist.php?hostformat=hosts&showintro=0&mimetype=plaintext" }
    "Fademind_ADs"               = { url = "https://raw.githubusercontent.com/FadeMind/hosts.extras/master/UncheckyAds/hosts" }
    "hostsVN"                    = { url = "https://raw.githubusercontent.com/bigdargon/hostsVN/master/hosts" }
    "Fademind2o7"                = { url = "https://raw.githubusercontent.com/FadeMind/hosts.extras/master/add.2o7Net/hosts" }
    "CrazyMax"                   = { url = "https://raw.githubusercontent.com/crazy-max/WindowsSpyBlocker/master/data/hosts/spy.txt" }
    "GeoffreyFrogeye"            = { url = "https://hostfiles.frogeye.fr/firstparty-trackers-hosts.txt" }
    "DandelionSprout"            = { url = "https://raw.githubusercontent.com/DandelionSprout/adfilt/master/Alternate%20versions%20Anti-Malware%20List/AntiMalwareHosts.txt" }
    "FademindRisky"              = { url = "https://raw.githubusercontent.com/FadeMind/hosts.extras/master/add.Risk/hosts" }
    "URLhaus"                    = { url = "https://malware-filter.gitlab.io/malware-filter/urlhaus-filter-hosts.txt" }
    "DanPollock"                 = { url = "https://someonewhocares.org/hosts/hosts" }
    "Steven_Black"               = { url = "https://raw.githubusercontent.com/StevenBlack/hosts/master/hosts" }
    "POL_Cert"                   = { url = "https://hole.cert.pl/domains/v2/domains_hosts.txt" }
    "Lightswitch05_AT"           = { url = "https://www.github.developerdan.com/hosts/lists/ads-and-tracking-extended.txt" }
    "Lightswitch05_AMP"          = { url = "https://www.github.developerdan.com/hosts/lists/amp-hosts-extended.txt" }
  }
  static_dns = {
    # Core
    "router.home.vzkn.eu"  = { address = "10.10.0.1", type = "A", comment = "RB5009" },
    "switch.home.vzkn.eu"  = { address = "10.10.0.2", type = "A", comment = "CRS326" },
    "horraco.home.vzkn.eu" = { address = "10.10.0.8", type = "A", comment = "HORRACO" },
    "pdu.home.vzkn.eu"     = { address = "10.10.0.7", type = "A", comment = "APC AP7920 PDU" },
    "pi.home.vzkn.eu"      = { address = "10.10.0.10", type = "A", comment = "PI" },
    # NAS
    "aincrad.home.vzkn.eu" = { address = "10.10.0.11", type = "A", comment = "Aincrad-NAS" },
    "caddy.home.vzkn.eu"   = { address = "10.10.0.11", type = "A", comment = "Aincrad-Caddy" },
    "stash.vzkn.eu"        = { address = "10.10.0.11", type = "A", comment = "Aincrad-Stash" },
    "emby.vzkn.eu"         = { address = "10.10.0.11", type = "A", comment = "Aincrad-Emby" },
    "music.vzkn.eu"        = { address = "10.10.0.11", type = "A", comment = "Aincrad-Navidrome" },
    "silo.vzkn.eu"         = { address = "10.10.0.11", type = "A", comment = "Aincrad-Silo" },
    "dedupe.vzkn.eu"       = { address = "10.10.0.11", type = "A", comment = "Aincrad-Media-Dedupe" },
    "tdarr.vzkn.eu"        = { address = "10.10.0.11", type = "A", comment = "Aincrad-Tdarr" },
    "code.vzkn.eu"         = { address = "10.10.0.11", type = "A", comment = "Aincrad-Code-Server" },
    "syncthing.vzkn.eu"    = { address = "10.10.0.11", type = "A", comment = "Aincrad-Syncthing" },
    # NAS - Minio S3
    "s3.vzkn.eu"  = { address = "10.10.0.11", type = "A", comment = "Minio-S3-API" },
    "s3c.vzkn.eu" = { address = "10.10.0.11", type = "A", comment = "Minio-Console" },
    # NAS - Garage S3
    "api.s3.vzkn.eu"   = { address = "10.10.0.11", type = "A", comment = "Garage-S3-API" },
    "web.s3.vzkn.eu"   = { address = "10.10.0.11", type = "A", comment = "Garage-S3-Web" },
    "garage.vzkn.eu"   = { address = "10.10.0.11", type = "A", comment = "Garage-WebUI" },
    "admin.s3.vzkn.eu" = { address = "10.10.0.11", type = "A", comment = "Garage-Admin-API" },
    # K8s
    "alfheim" = { address = "10.10.0.21", type = "A", comment = "alfheim" },
    "alne"    = { address = "10.10.0.22", type = "A", comment = "alne" },
    "ainias"  = { address = "10.10.0.23", type = "A", comment = "ainias" },
    "granzam" = { address = "10.10.0.24", type = "A", comment = "granzam" },
    "tolbana" = { address = "10.10.0.25", type = "A", comment = "tolbana" },
    # Netboot
    "matchbox.home.vzkn.eu" = { address = "10.10.0.30", type = "A", comment = "Matchbox" },
    # Engineering thesis lab: *.inz.vzkn.eu -> Cilium Gateway LB IP on vostro (LAN only)
    "inz.vzkn.eu" = { address = "10.50.0.11", type = "A", match_subdomain = true, comment = "inz-platform Gateway" },
    # HASS ZigBee
    "slzb.home.vzkn.eu" = { address = "10.10.0.65", type = "A", comment = "SLZB" },
    # 3D Printing
    "qidi-q2.home.vzkn.eu" = { address = "10.20.0.221", type = "A", comment = "Qidi-Q2" },
  }

  all_vlans = [for vlan in local.vlans : vlan.name]
  vlans = {
    "Servers" = {
      name        = "Servers"
      vlan_id     = 10
      network     = "10.10.0.0"
      cidr_suffix = "24"
      gateway     = "10.10.0.1"
      dhcp_pool   = ["10.10.0.195-10.10.0.199"]
      dns_servers = ["10.10.0.1"]
      domain      = "srv.h.vzkn.eu"
      pxe = {
        server     = "10.10.0.30"
        script_url = "http://10.10.0.30/boot.ipxe"
      }
      static_leases = {
        ### Rack - Routing Switching WiFing
        "10.10.0.2" = { name = "CRS326", mac = "F4:1E:57:9E:6D:A1" }
        # APC AP7920 PDU — static IP set on the device itself (old AOS DHCP
        # needs the APC vendor cookie); lease kept here as documentation.
        # "10.10.0.7" = { name = "APC-PDU", mac = "00:C0:B7:D8:AF:D6" }
        "10.10.0.8" = { name = "HORRACO", mac = "1C:2A:A3:1E:5B:5A" }
        "10.10.0.9" = { name = "wAP-AX", mac = "F4:1E:57:80:43:C3" }
        ### Rack - NAS & Servers
        "10.10.0.10" = { name = "pi", mac = "00:E0:4C:36:2A:CD" }
        "10.10.0.11" = { name = "aincrad", mac = "F8:F2:1E:47:00:70" } # "10.10.0.11" = { name = "aincrad", mac = "9C:6B:00:79:11:99" } # 9C:DC:71:46:0F:20
        ### Rack - K8s Control Plane Nodes
        "10.10.0.15" = { name = "saga", mac = "E0:51:D8:1F:43:3D" }
        "10.10.0.16" = { name = "eir", mac = "E0:51:D8:1F:AC:84" }
        "10.10.0.17" = { name = "skuld", mac = "E0:51:D8:1F:B6:95" }
        ### Rack - K8s Worker Nodes
        "10.10.0.21" = { name = "alfheim", mac = "F8:F2:1E:CD:7A:30" }
        "10.10.0.22" = { name = "alne", mac = "3C:FD:FE:02:06:80" }
        "10.10.0.23" = { name = "ainias", mac = "44:49:88:03:C7:CC" }
        "10.10.0.24" = { name = "granzam", mac = "F8:75:A4:09:50:FD" } # former omnichassis-bench
        "10.10.0.25" = { name = "tolbana", mac = "52:54:00:10:10:25" } # VM on aincrad
        # Rack - HASS ZigBee Coordinator
        "10.10.0.65" = { name = "slzb", mac = "F4:65:0B:44:F3:EB" }
      }
    },
    "IoT" = {
      name        = "IoT"
      vlan_id     = 20
      network     = "10.20.0.0"
      cidr_suffix = "24"
      gateway     = "10.20.0.1"
      dhcp_pool   = ["10.20.0.10-10.20.0.200"]
      dns_servers = ["10.20.0.1"]
      domain      = "iot.h.vzkn.eu"
      static_leases = {
        # Wired on router ether2; isolated via st_iot_isolated. Wi-Fi must stay off.
        "10.20.0.221" = { name = "Qidi-Q2", mac = "02:AA:B8:F8:95:7A" }
        # Smart Plugs
        "10.20.0.230" = { name = "Shelly-1", mac = "BC:FF:4D:44:06:CB" }
        # ESPHome LoRa nodes
        "10.20.0.210" = { name = "e290-rx-home", mac = "AC:A7:04:E1:3E:04" } # unit #2 (working display); #1 broke its display, #3 = office TX
        "10.20.0.211" = { name = "e290-tx-office", mac = "AC:A7:04:E1:48:24" }
        # Meshtastic
        "10.20.0.215" = { name = "e290-meshtastic", mac = "AC:A7:04:E1:40:70" } # dead-display unit, stationary; V3 = mobile (BT only, no lease)
        # Smart TV
        "10.20.0.240" = { name = "Chromecast-Bedroom", mac = "DC:E5:5B:8B:E4:EB" }
        "10.20.0.241" = { name = "Chromecast-Bedroom-Vectra", mac = "BC:C7:DA:9E:0E:EC" }
        "10.20.0.242" = { name = "Chromecast-Living-Room", mac = "92:04:7C:5B:39:EA" }
        "10.20.0.243" = { name = "Homatics-Living-Room-Wired", mac = "8C:98:06:7F:8A:09" }
        "10.20.0.249" = { name = "Chromecast-Living-Room-Wired", mac = "E8:C6:E6:22:11:DD" }
        # Home Appliances
        "10.20.0.250" = { name = "Samsung-Fridge", mac = "34:55:E5:92:D0:77" }
      }
    },
    # "Security" = {
    #   name          = "Security"
    #   vlan_id       = 30
    #   network       = "10.30.0.0"
    #   cidr_suffix   = "24"
    #   gateway       = "10.30.0.1"
    #   dhcp_pool     = ["10.30.0.100-10.20.0.199"]
    #   dns_servers   = ["10.30.0.1"]
    #   domain        = "sec.h.vzkn.eu"
    #   static_leases = {}
    # },
    "Guest" = {
      name        = "Guest"
      vlan_id     = 99
      network     = "10.99.0.0"
      cidr_suffix = "24"
      gateway     = "10.99.0.1"
      dhcp_pool   = ["10.99.0.10-10.99.0.250"]
      dns_servers = ["9.9.9.9", "149.112.112.112"]
      domain      = "gst.h.vzkn.eu"
      static_leases = {
        "10.99.0.13" = { name = "angelika-laptop", mac = "E0:D0:45:9E:7A:7D" }
      }
    },
    "Trusted" = {
      name        = "Trusted"
      vlan_id     = 100
      network     = "10.100.0.0"
      cidr_suffix = "24"
      gateway     = "10.100.0.1"
      dhcp_pool   = ["10.100.0.100-10.100.0.199"]
      dns_servers = ["10.100.0.1"]
      domain      = "trst.h.vzkn.eu"
      static_leases = {
        # VX Main PC
        "10.100.0.100" = { name = "vx-prime-cable", mac = "10:FF:E0:35:10:A4" }
        "10.100.0.101" = { name = "vx-prime-wlan", mac = "1A:F0:F2:74:21:3B" }
        "10.100.0.102" = { name = "vx-prime-10g-1", mac = "9C:DC:71:46:0F:20" }
        "10.100.0.103" = { name = "vx-prime-10g-2", mac = "9C:DC:71:46:0F:21" }
        # VX Notebook
        "10.100.0.104" = { name = "vx-t480-wlan", mac = "8E:80:A3:1F:3D:3B" }
        # Omnichassis DK2 HIL box (Wi-Fi); outside st_trusted_devices on purpose
        "10.100.0.105" = { name = "dk2-hil", mac = "10:98:C3:64:03:2A" }
        # VX Mobile
        "10.100.0.110" = { name = "vx-s25-u", mac = "80:75:BF:AF:49:0D" }
      }
    },
    # Engineering thesis lab (inz-platform): single Talos node "vostro".
    # Isolated by default deny: internet, DNS and NTP only; reachable from Trusted.
    # .1 gateway, .2-.6 DHCP (Talos maintenance boot), .10 vostro, .11-.12 Cilium LB pool.
    "Inz" = {
      name          = "Inz"
      vlan_id       = 50
      network       = "10.50.0.0"
      cidr_suffix   = "28"
      gateway       = "10.50.0.1"
      dhcp_pool     = ["10.50.0.2-10.50.0.6"]
      dns_servers   = ["10.50.0.1"]
      domain        = "inz.h.vzkn.eu"
      static_leases = {}
    },
    "DMZ" = {
      name        = "DMZ"
      vlan_id     = 200
      network     = "10.200.0.0"
      cidr_suffix = "24"
      gateway     = "10.200.0.1"
      dhcp_pool   = ["10.200.0.100-10.200.0.199"]
      dns_servers = ["9.9.9.9", "149.112.112.112"]
      domain      = "dmz.h.vzkn.eu"
      static_leases = {
        "10.200.0.50" = { name = "ripe-atlas-probe", mac = "D8:58:D7:03:07:3C" }
      }
    }
  }
}
