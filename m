From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: add missing lib inputs
Date: Wed, 03 Mar 2021 17:57:05 +0000
Message-ID: <114290.c789936904@nixpkgs.nixlore.dev>
In-Reply-To: <114290@nixpkgs.nixlore.dev>
References: <114290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114290#issuecomment-789936904
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114290` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build and already failed to build on hydra master:

- beetsExternalPlugins.check: https://termbin.com/a2bf4
- magnetophonDSP.MBdistortion: https://termbin.com/1pbq

16 packages built:

- beetsExternalPlugins.alternatives
- beetsExternalPlugins.copyartifacts
- beetsExternalPlugins.extrafiles
- chickenPackages.chicken (chickenPackages_5.chicken)
- chickenPackages.egg2nix (chickenPackages_5.egg2nix)
- chickenPackages_4.chicken
- chickenPackages_4.egg2nix
- magnetophonDSP.CharacterCompressor
- magnetophonDSP.CompBus
- magnetophonDSP.ConstantDetuneChorus
- magnetophonDSP.LazyLimiter
- magnetophonDSP.RhythmDelay
- magnetophonDSP.VoiceOfFaust
- magnetophonDSP.faustCompressors
- magnetophonDSP.pluginUtils
- magnetophonDSP.shelfMultiBand
