From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] haskellPackages: update stackage and hackage
Date: Fri, 23 Jul 2021 11:03:18 +0000
Message-ID: <130424.c885563001@nixpkgs.nixlore.dev>
In-Reply-To: <130424@nixpkgs.nixlore.dev>
References: <130424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130424#issuecomment-885563001
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://github.com/cdepillabout/nix-haskell-updates-status/tree/b86c2b1ff7f86ffcdd18e905c2b2f23b6770477e, it looks like the following are now additionally failing.

agda stuff:

- [ ] [[:iphone::hourglass_flowing_sand:]](https://hydra.nixos.org/build/148413832) [[:apple::x:]](https://hydra.nixos.org/build/148413847) [[:penguin::x:]](https://hydra.nixos.org/build/148413844) [agdaPackages.agda-categories](https://hydra.nixos.org/eval/1688544?filter=agdaPackages.agda-categories) @alexarice @turion
- [ ] [[:iphone::hourglass_flowing_sand:]](https://hydra.nixos.org/build/148413836) [[:apple::x:]](https://hydra.nixos.org/build/148413835) [[:penguin::x:]](https://hydra.nixos.org/build/148413831) [agdaPackages.agda-prelude](https://hydra.nixos.org/eval/1688544?filter=agdaPackages.agda-prelude) @alexarice @laMudri @turion
- [ ] [[:iphone::hourglass_flowing_sand:]](https://hydra.nixos.org/build/148413842) [[:apple::x:]](https://hydra.nixos.org/build/148413843) [[:penguin::x:]](https://hydra.nixos.org/build/148413845) [agdaPackages.cubical](https://hydra.nixos.org/eval/1688544?filter=agdaPackages.cubical) @alexarice @ryanorendorff
- [ ] [[:iphone::hourglass_flowing_sand:]](https://hydra.nixos.org/build/148413837) [[:apple::x:]](https://hydra.nixos.org/build/148413849) [[:penguin::x:]](https://hydra.nixos.org/build/148413846) [agdaPackages.functional-linear-algebra](https://hydra.nixos.org/eval/1688544?filter=agdaPackages.functional-linear-algebra) @ryanorendorff
- [ ] [[:iphone::hourglass_flowing_sand:]](https://hydra.nixos.org/build/148413830) [[:apple::x:]](https://hydra.nixos.org/build/148413838) [[:penguin::x:]](https://hydra.nixos.org/build/148413834) [agdaPackages.generic](https://hydra.nixos.org/eval/1688544?filter=agdaPackages.generic) @alexarice @turion

other packages:

- [x] [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/148376227) [[:apple::heavy_check_mark:]](https://hydra.nixos.org/build/148229749) [[:penguin::heavy_check_mark:]](https://hydra.nixos.org/build/148386697) [haskellPackages.rel8](https://hydra.nixos.org/eval/1688544?filter=haskellPackages.rel8) @sternenseemann
