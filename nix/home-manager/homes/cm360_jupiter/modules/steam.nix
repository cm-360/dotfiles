{
  config,
  inputs,
  ...
}:
{
  imports = [
    inputs.steam-nix.homeModules.default
  ];

  steamNix = {
    enable = true;

    inherit (inputs.secrets.steam) userId;

    # https://developer.valvesoftware.com/wiki/Add_Non-Steam_Game

    # https://github.com/sonic2kk/steamtinkerlaunch/issues/1117

    # https://dev.to/wesellistools/i-parsed-steams-binary-shortcutsvdf-with-zero-dependencies-40m5
    # https://github.com/wesellis/deckport/blob/main/deckport.py

    # $HOME/.local/share/Steam/steamapps/common/Steam Controller Configs/$STEAM_USER_ID/config
    # https://steamcommunity.com/app/353370/discussions/0/490123197949057473/

    # https://github.com/Cloudef/nixos-flake/blob/master/modules/steamdeck-experience.nix
    # https://github.com/Jovian-Experiments/Jovian-NixOS/pull/500

    games = {
      emulationstation = {
        id = 4158415833;

        nonSteamShortcut = {
          appName = "EmulationStation";
          exePath = "${config.home.profileDirectory}/bin/es-de";
          startDir = config.home.homeDirectory;
        };

        artwork = {
          # https://www.steamgriddb.com/grid/576517
          cover = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/grid/34162e1f9f54d5293e6c67c34e8c08e3.png";
            sha256 = "0d62sy54w2rgj2lm65ilhpr5a0hk8bdd5xny46kvqhil0ivmi6da";
          };
          # https://www.steamgriddb.com/grid/576513
          wideCover = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/grid/df9d3ca9a2238e04e79ea8d235a6236e.png";
            sha256 = "15g01aapfl1i8lc17ifrg0xzdvdzc1blxlx2xigs48v1hxf2pqhn";
          };
          # https://www.steamgriddb.com/hero/137663
          background = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/hero/053d7a8d71fa14c801df3e1f32c4e652.png";
            sha256 = "1flddrdz0r1ql3lfzfxf2603imrxy34nbrf82jxr5hwh08k1knqv";
          };
          # https://www.steamgriddb.com/logo/121221
          logo = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/logo/96fddc1d238e5b8a9a5fa1e2dd3bd296.png";
            sha256 = "10xg0pyr5ahm60rk59ayxrcnxcvi8ldly3sx23gdvpp70czk3rrh";
          };
          # https://www.steamgriddb.com/icon/39259
          icon = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/icon/925d278231dfd856648289a948676aab.png";
            sha256 = "1pwgk14zmn9znqbp4sxgldaxf4ziqinpw8ppvqdvbw4f8z1gkfha";
          };
        };
      };

      heroic = {
        id = 3314670661;

        # TODO: settings
        # - general / add games to steam automatically
        # - general / start in console mode
        # - advanced / hide heroic window when launching games from heroic:// links

        nonSteamShortcut = {
          appName = "Heroic Games Launcher";
          exePath = "${config.home.profileDirectory}/bin/heroic";
          startDir = config.home.homeDirectory;

          launchOptions = "--no-sandbox";
        };

        artwork = {
          # https://www.steamgriddb.com/grid/311139
          cover = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/grid/e022cb640ae8809689b66b0eb6464305.png";
            sha256 = "0fhgbs3bhlkxhi1ifapbvj6mabaazj0an099s9lvnaybc6k6d4ab";
          };
          # https://www.steamgriddb.com/grid/311138
          wideCover = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/grid/726d04d0731a3930f3359dca8f721168.png";
            sha256 = "0wcclzzq656bl8k0vbv26hblkw6sr9589yrvblk0niss9vns01ki";
          };
          # https://www.steamgriddb.com/hero/152131
          background = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/hero/7b909f689ea0cb39d2d7e420d0019bab.png";
            sha256 = "0q712d3qharz1zkzn4l009anp1i3flcmajbvnbx0r3w3fba871bl";
          };
          # https://www.steamgriddb.com/logo/78805
          logo = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/logo/f44d2854e944ac5223c15b2abdf57f38.png";
            sha256 = "1l7bqd7b122hzwzk00c3h325ai70j8d6sh2nq9dfj59cilxiyshs";
          };
          # https://www.steamgriddb.com/icon/33171
          icon = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/icon/9f73f765160d33280216b73b6378c068.png";
            sha256 = "1ds29niy38gyrm4kbvmxr156k692ns9fixj9ax3dpg51df5ffikv";
          };
        };
      };

      prism-launcher = {
        id = 3343305610;

        nonSteamShortcut = {
          appName = "Prism Launcher";
          exePath = "${config.home.profileDirectory}/bin/prismlauncher";
          startDir = config.home.homeDirectory;
        };

        # https://www.steamgriddb.com/collection/5931
        artwork = {
          cover = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/grid/b1bf507b4b8a49497a0057fed8e0699b.png";
            sha256 = "0kr2hg8787lh41b29apmd8zzby2r8cd186qzh49spmsakcipkh5q";
          };
          wideCover = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/grid/0f0dbf741fee6dcb6c2312cedf05cda6.png";
            sha256 = "0qafzha8ypiwm43mgwd2q2r4j2dfslw8pz9ybqvva615g1qb2389";
          };
          background = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/hero/77fd1d4f4e2edb4384e207a1ab551f9f.png";
            sha256 = "1lqsyxpkmxs6zchh8ibjl261r9hd7idcj9kl612x8gzjl9akgn5m";
          };
          logo = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/logo/d9d7e6e233143a9c523113333e4d961b.png";
            sha256 = "1bbr6khp1ykj6cpbmg3nw3b3zhgwh3wfy1brc7zdvpw06fd59b2f";
          };
          icon = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/icon/bb8bf48a4f86fb1a77d0d0953d87958e.png";
            sha256 = "0rqlwygncb3mxbgmnpm8dzy43ayf4rabprv215f9g9bj4y5b97ra";
          };
        };
      };

      azahar = {
        id = 3323749334;

        nonSteamShortcut = {
          appName = "Azahar";
          exePath = "${config.home.profileDirectory}/bin/azahar";
          startDir = config.home.homeDirectory;
        };

        artwork = {
          # https://www.steamgriddb.com/grid/554632
          cover = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/grid/59fea7c4ad0b40932ec84b60690e3d3f.png";
            sha256 = "0j5icpl80k9920mrclv407vsah7ff0f5rc71dr67yw1whasvafv5";
          };
          # https://www.steamgriddb.com/grid/554635
          wideCover = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/grid/410bf28cb61e48081deb2f8c8c7c2f71.png";
            sha256 = "1qsrmqz2b8j9424v3pwvgdlzksh1l8v8qw6q173lrx1mgv1862rz";
          };
          # https://www.steamgriddb.com/hero/132546
          background = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/hero/4af42f2538ae50c1ca0f101c6989b4fc.png";
            sha256 = "1cwckxdzjjkg4zb9wgjy0y3qwsjcan15i4crc9apvlfwb2ghb6gg";
          };
          # https://www.steamgriddb.com/logo/135306
          logo = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/logo/6c5ff7287a613ac6c8db7fc3e32429b3.png";
            sha256 = "1cgn551yjw25anczrg99qg9s69n2lrplsg30rrn1vb433bb83jk6";
          };
          # https://www.steamgriddb.com/icon/76576
          icon = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/icon/8b3432e34d73182c191e65586b395c06.png";
            sha256 = "0zvzzk31njvbml2frzw7k4y6pjhxyciwrgakkcggsvimjaqbqac2";
          };
        };
      };

      cemu = {
        id = 4159795679;

        nonSteamShortcut = {
          appName = "Cemu";
          exePath = "${config.home.profileDirectory}/bin/Cemu";
          startDir = config.home.homeDirectory;
        };

        artwork = {
          # https://www.steamgriddb.com/grid/224838
          cover = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/grid/7cb846280bd487e795a19c7d7b23bb53.png";
            sha256 = "01fmwzynvv440cpk12cizx71zwcxijxz4v366jkk69ycqs90d6y8";
          };
          # https://www.steamgriddb.com/grid/224837
          wideCover = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/grid/2a263fe984c356995c21cf0def8ddadb.png";
            sha256 = "1375ailnx5varwp5df5lqa03vkkdn3sm5nlj3dgf9h85xnb23pvm";
          };
          # https://www.steamgriddb.com/hero/128561
          background = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/hero/888cf840fce77d0077da7fbdfcb7859e.png";
            sha256 = "1i506qjj6scspz6mvbjkvf86m74h2qfzxr9r5h6hz0187kszc9w8";
          };
          # https://www.steamgriddb.com/logo/5449
          logo = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/logo/67fe0f66449e31fdafdc3505c37d6acb.png";
            sha256 = "1wpa3y5ifw6qis24jvzgkchvmm8gigjv7v6qa080q1i5c5xnnd1v";
          };
          # https://www.steamgriddb.com/icon/3704
          icon = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/icon/9308b0d6e5898366a4a986bc33f3d3e7.ico";
            sha256 = "0s4l5j6z980m9xg4wck0w8jxdp9vz16pbdmj0kpfka1bagv7h6r8";
          };
        };
      };

      dolphin-emu = {
        id = 4039123284;

        nonSteamShortcut = {
          appName = "Dolphin Emulator";
          exePath = "${config.home.profileDirectory}/bin/dolphin-emu";
          startDir = config.home.homeDirectory;
        };

        # https://www.steamgriddb.com/collection/6793
        artwork = {
          cover = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/grid/8b4f5b5b0f8ad3f9608c60b4415f9fcd.png";
            sha256 = "0pdk9v2ln76fb23m5j26vp9bg7whw7jw91p3i97ba5lwd2n7zix0";
          };
          wideCover = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/grid/6692e03714de64fbc32753e3312b1071.png";
            sha256 = "10502kmrv0c0ijgc89w6law265lwircqz56lbb4kydqgrq8npikd";
          };
          background = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/hero/28f248e9279ac845995c4e9f8af35c2b.png";
            sha256 = "1jxxii7c8wiyriqv0hjc4iv458gpbmd4cv3wrbd6rsnhlg8bzh3d";
          };
          logo = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/logo/76c073d8a82d9ddaf993300be03ac70f.png";
            sha256 = "04xrkwby95zn2mcirf556m9i1813brjh6xcpn134bhpy860vwpiz";
          };
          icon = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/icon/7d2a383e54274888b4b73b97e1aaa491.ico";
            sha256 = "1bcgwwf62xzk4bb4364h5svdv6m51p9r46q2q0znbyj6rb0qn82c";
          };
        };
      };

      eden = {
        id = 4264709168;

        nonSteamShortcut = {
          appName = "Eden";
          exePath = "${config.home.profileDirectory}/bin/eden";
          startDir = config.home.homeDirectory;
        };

        artwork = {
          # https://www.steamgriddb.com/grid/571259
          cover = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/grid/174b4233c093b0bf83e7c6fca65fae2a.png";
            sha256 = "0p7mnkviks3kirxb28gz2qhliv9jwdn7wn1xbc9n4zpprrrqr2xi";
          };
          # https://www.steamgriddb.com/grid/571533
          wideCover = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/grid/f0ba96a506d7109bd0ec7c26bc957911.png";
            sha256 = "03v43mkjzg4skv2k45c6nl05hl85xfm24gim2649ggzyhqq3k161";
          };
          # https://www.steamgriddb.com/hero/136269
          background = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/hero/a960ee65d36125cfe5f126bd326ff75b.png";
            sha256 = "02l2m6yp45fn70qz35kimccs99c2nvm7hbnvman3c29ymbn1y29a";
          };
          # https://www.steamgriddb.com/logo/139018
          logo = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/logo/6c0edd40bc18715488dd4ed8abb93a60.png";
            sha256 = "0299hcijz2m0y7kgjlnwl54hz1knj5jlhxalvbnrdhhdaz1w42b0";
          };
          # https://www.steamgriddb.com/icon/80044
          icon = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/icon/70bd245bf961a7fd0582ae723f4e9fc8.png";
            sha256 = "15j3dy5dhlx6f3989j3m0mbjqfzblbangl6wv81bq4aq32diwagx";
          };
        };
      };

      melonds = {
        id = 3485042148;

        nonSteamShortcut = {
          appName = "melonDS";
          exePath = "${config.home.profileDirectory}/bin/melonDS";
          startDir = config.home.homeDirectory;
        };

        artwork = {
          # https://www.steamgriddb.com/grid/186238
          cover = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/grid/4084735373939b7a6a22913f67794bf2.png";
            sha256 = "1lk7m2wifihdz9h79qgzf83iy362qfi2w10ma3zc0hz8c9cmdl6b";
          };
          # https://www.steamgriddb.com/grid/161905
          wideCover = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/grid/c89cba291bc215156d3957521eb72d58.png";
            sha256 = "11hlmn4mj6c1gxj8nnsg7hzdcw0244jd4i1xb5bsaab659clk4rq";
          };
          # https://www.steamgriddb.com/hero/84930
          background = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/hero/e37a232b5cc035a194f4ef7b43cbdabb.jpg";
            sha256 = "18g9pr62v4a1gd5my7s2j7lm52kkcfw631wmm3gw52xpgl1pfqfa";
          };
          # https://www.steamgriddb.com/logo/4446
          logo = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/logo/0887f1a5b9970ad13f46b8c1485f7900.png";
            sha256 = "0w7dp7pwfajv7qk0xdwpplxzm33ig8wzipwcywlai31kcfj6jabd";
          };
          # https://www.steamgriddb.com/icon/13736
          icon = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/icon/9c156653d889d37811915236feed8660.ico";
            sha256 = "0y58vay6m7l9i5s7r7rpz6c15zx2fn1sj0r54j9ayshc58yjddns";
          };
        };
      };

      mgba = {
        id = 3672317289;

        nonSteamShortcut = {
          appName = "mGBA";
          exePath = "${config.home.profileDirectory}/bin/mgba-qt";
          startDir = config.home.homeDirectory;
        };

        # https://www.steamgriddb.com/collection/2701
        artwork = {
          cover = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/grid/d280a227a8ef77d87a5d18037c52776a.png";
            sha256 = "11j2viirwcdzys3cl67p9hhgf16979hbrkg3b6annccx083420sw";
          };
          wideCover = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/grid/7088b9d5b6a444224cf6380dcfe61554.png";
            sha256 = "02h6njcknvqasjn5k4adrkc06dm1llqc0gp1cz8b6r3ip4r7zsxy";
          };
          background = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/hero/3a2f70457fa690a6eff27ac5c8abed30.png";
            sha256 = "1k99xp03d0g6yikz7kslhxgpafkdbfb5flb5yljdazbb7xkb4i8x";
          };
          logo = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/logo/f0ba46d49fb8aaa73c357600ce574db8.png";
            sha256 = "18bk7m1ym307fd5dnw2qk9m9mkj2iqz0wkmy2cw9lffc65cq5vl9";
          };
          # https://www.steamgriddb.com/icon/15396
          icon = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/icon/5b46370c9fd40a27ce2b2abc281064de.ico";
            sha256 = "12m8ydimfz3gn3w02zmdsw4cn98n9484aci4wf1cxilrap4jq8n7";
          };
        };
      };

      ryujinx = {
        id = 3796149762;

        nonSteamShortcut = {
          appName = "Ryujinx";
          exePath = "${config.home.profileDirectory}/bin/Ryujinx.sh";
          startDir = config.home.homeDirectory;
        };

        artwork = {
          # https://www.steamgriddb.com/grid/670369
          cover = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/grid/e5df41ec9015730f68155c23b1cd940a.png";
            sha256 = "0iqxkr7lxbrx733zxdb4zsq42w1rh0f4zzbb77mibryq584a41wi";
          };
          # https://www.steamgriddb.com/grid/670370
          wideCover = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/grid/6580fca8e92c4b2d2914e8870bc5e6ab.png";
            sha256 = "00qmni7fiiwjdfjvalb0wvfdjfrksbfryhmsbiabmgvpnd8cf9c5";
          };
          # https://www.steamgriddb.com/hero/152455
          background = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/hero/cf6817ec68fc440ae19310001043c2e1.png";
            sha256 = "15yalfjpgzvrpbdsx1aqmqxm0dalqhdfgy4fi5wawldjy9abmzvc";
          };
          # https://www.steamgriddb.com/logo/155058
          logo = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/logo/c8c1187e2f3b7de4b7bdf04306e45567.png";
            sha256 = "0vj1ff4kl0ghywyd5hd48x1z16py8cckl7pxn0yd4p27rs9nidyd";
          };
          # https://www.steamgriddb.com/icon/77316
          icon = builtins.fetchurl {
            url = "https://cdn2.steamgriddb.com/icon/173e2651eab4faf2d8c14c5e3ff8f1a0.ico";
            sha256 = "12nb1vgy89i4aj8k0qxnv3bf05001wc4dd97brdwwyk6cb4vmzxb";
          };
        };
      };
    };
  };
}
