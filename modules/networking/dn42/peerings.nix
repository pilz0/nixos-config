{
  ...
}:
{
  imports = [
    ./peerings-module.nix
  ];

  config = {
    modules = {
      dn42.peerings = {
        kioubit_de2 = {
          peerLinkLocal = "fe80::ade0";
          ownLinkLocal = "fe80::ade1";
          asNumber = "4242423914";
          publicWireguardEndpoint = "de2.g-load.eu:20663";
          publicWireguardKey = "B1xSG/XTJRLd+GrWDsB06BqnIq8Xud93YVh/LYYYtUY=";
        };

        Antibuilding = {
          peerLinkLocal = "fe80::acab";
          ownLinkLocal = "fe80::1312";
          asNumber = "4242421403";
          publicWireguardEndpoint = "pogopeering.dn42.antibuild.ing:1";
          publicWireguardKey = "4UTrN0YlflDPRhH9ak5nwrZrL0IrJiZUkEUiSuboRUc=";
        };

        dn42_lare = {
          peerLinkLocal = "fe80::3035:131";
          ownLinkLocal = "fe80::1312";
          asNumber = "4242423035";
          publicWireguardEndpoint = "de01.dn42.lare.cc:20663";
          publicWireguardKey = "dwtxXvpgWCGtX/QKFDaLXsWYRPd08Tg1JGsvzLudgjw=";
        };

        haaien_dn42 = {
          peerLinkLocal = "fe80::497a";
          ownLinkLocal = "fe80::1312";
          asNumber = "4242420575";
          publicWireguardEndpoint = "hortorum.eukaryote.eu:42422";
          publicWireguardKey = "EsLAjyP7oYoPqMDO0nmfC3DxpyER+7yPFBaGIntr0lA=";
        };

        iedon_dn42 = {
          peerLinkLocal = "fe80::2189:e9";
          ownLinkLocal = "fe80::2189:e9";
          asNumber = "4242422189";
          publicWireguardEndpoint = "157.90.129.252:55449";
          publicWireguardKey = "FHp0OR4UpAS8/Ra0FUNffTk18soUYCa6NcvZdOgxY0k=";
        };

        april_dn42 = {
          peerLinkLocal = "fe80::1442:1";
          ownLinkLocal = "fe80::1312";
          asNumber = "4242422593";
          publicWireguardEndpoint = "de01.dn42.lare.cc:21403";
          publicWireguardKey = "ZOuvH1ZzCxZR+MHCAGkLdZCkO3/tF0hbHTdI7NNzVik=";
          publicWireguardPort = "420";
        };

        # ernst_is_dn42 = {
        #   peerLinkLocal = "fe80::1312";
        #   ownLinkLocal = "fe80::acab";
        #   asNumber = "4242420064";
        #   publicWireguardEndpoint = "bm-a8a15955396b.nodes.ernst.is:51832";
        #   publicWireguardKey = "PK8cQ3ghSNYPMurgTPXGXoHkYvqseRZgBa9oGVO+dzM=";
        # };

        ETWAS_DN42 = {
          peerLinkLocal = "fe80::1312";
          ownLinkLocal = "fe80::acab";
          asNumber = "4242422264";
          publicWireguardEndpoint = "swagger.bahnapi.etwas.me:22265";
          publicWireguardKey = "iYyFQsmCqaDB1XVmAkYPvG4cRWcYiEmIauVTolX8vlU=";
        };

        NOJUS_DN42 = {
          peerLinkLocal = "fe80::706c:6569:6164:6573";
          ownLinkLocal = "fe80::acab";
          asNumber = "4242420069";
          publicWireguardEndpoint = "89.58.50.220:20663";
          publicWireguardKey = "E7prDWy9ASb1jPL4NUZejT9xei9xTp63OJ+Bi1dnpWk=";
        };

        ffdaDN42_R1 = {
          peerLinkLocal = "fe80::6766";
          ownLinkLocal = "fe80::21:4958";
          asNumber = "4242421084";
          publicWireguardEndpoint = "dn42-router1.darmstadt.freifunk.net:20663";
          publicWireguardKey = "AgxBVyDU2WyHRe+SdZLQhmq96TGFGRb+ZRjeQDYaw0Q=";
        };

        ffdaDN42_R2 = {
          peerLinkLocal = "fe80::6766";
          ownLinkLocal = "fe80::21:4958";
          asNumber = "4242421084";
          publicWireguardEndpoint = "dn42-router2.darmstadt.freifunk.net:20663";
          publicWireguardKey = "8WRX+ED+mWOVirSlLx8To8QycVudUri7VhrxLBLgARo=";
        };

        prefixlabs = {
          peerLinkLocal = "fe80::1240:11";
          ownLinkLocal = "fe80::1312";
          asNumber = "4242421240";
          publicWireguardEndpoint = "de-01.prefixlabs.net:20663";
          publicWireguardKey = "ixeEBfac1BXpjNKbxcgL6Beg9HTgtmq6CjHIfMwNSDw=";
          publicWireguardPort = "1328";
        };

        NOT_MNT = {
          peerLinkLocal = "fe80::d311";
          ownLinkLocal = "fe80::acab";
          asNumber = "4242420020";
          publicWireguardEndpoint = "dn42.iputils.de:20663";
          publicWireguardKey = "MJd3RQEM6+uFx1376rpIC99XWanD9e3iE3aFS2wa9TI=";
          publicWireguardPort = "20";
        };

        maraun_dn42 = {
          peerLinkLocal = "fe80::2225";
          ownLinkLocal = "fe80::acab";
          asNumber = "4242422225";
          publicWireguardEndpoint = "dn42-de.maraun.de:20663";
          publicWireguardKey = "uS1AYe7zTGAP48XeNn0vppNjg7q0hawyh8Y0bvvAWhk=";
        };

        e3e = {
          peerLinkLocal = "fe80::acab";
          ownLinkLocal = "fe80::1312";
          asNumber = "4242421111";
          publicWireguardEndpoint = "[2a01:239:35d:7400::1]:20663";
          publicWireguardKey = "/68diNYU0Lsa+gQ/FS8uaRoU0eYICc/xvaLo7yFSgCA=";
          publicWireguardPort = "421";
        };

        Katja_DN42 = {
          peerLinkLocal = "fe80::6b61";
          ownLinkLocal = "fe80::acab";
          asNumber = "4242421718";
          publicWireguardEndpoint = "router-a.dn42.zaphyra.eu:51833";
          publicWireguardKey = "B3ZZUvJ/ZG9dc9cl4t4wofD/+wsmm+r56Uh9hqPrZEE=";
        };
        darkpoint_DN42 = {
          peerLinkLocal = "fe80::150";
          ownLinkLocal = "fe80::acab";
          asNumber = "4242420150";
          publicWireguardEndpoint = "fra.darkpoint.xyz:20663";
          publicWireguardKey = "nfoxTtmJdBdxNR3TmfVLG13KA5E+ZtU+uIGCegxrxxw=";
          publicWireguardPort = "150";
        };
        clerie_DN42 = {
          peerLinkLocal = "fe80::1111";
          ownLinkLocal = "fe80::acab";
          asNumber = "4242422574";
          publicWireguardEndpoint = "dn42-il-gw1.net.clerie.de:50663";
          publicWireguardKey = "r38qvXqu26x4f6yUGxg44Ji4db/g2HK7RZwG7Boh+38=";
          publicWireguardPort = "163";
        };
        slop_dn42 = {
          peerLinkLocal = "fe80::125";
          ownLinkLocal = "fe80::1312";
          asNumber = "4242420125";
          publicWireguardEndpoint = "45.150.123.24:20663";
          publicWireguardKey = "sgYSxYeBQX9IMbcj7zv6UxYYq7QQPDfMdaxHFlTeckY=";
          publicWireguardPort = "125";
        };
      };
    };
  };
}
