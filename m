From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kakoune: Update plugins and fix powerline plugin
Date: Tue, 16 Mar 2021 00:00:51 +0000
Message-ID: <116485.c799841023@nixpkgs.nixlore.dev>
In-Reply-To: <116485@nixpkgs.nixlore.dev>
References: <116485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116485#issuecomment-799841023
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116485` at d8bd7816 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- kakounePlugins.auto-pairs-kak <https://gist.github.com/99d192cb68c32f7015f4c7828a835e10>
- kakounePlugins.connect-kak <https://gist.github.com/0c22aa1601deaafaa4c0585435869040>
- kakounePlugins.fzf-kak <https://gist.github.com/a4a2a72b966079b1dc55b32a06002f89>
- kakounePlugins.powerline-kak <https://gist.github.com/552743bc1879922cfabb54a474a628d9>
- kakounePlugins.prelude-kak <https://gist.github.com/e6f925521b23fb42bec3f1b4d08daa90>

  6 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/applications/editors/kakoune/plugins/generated.nix:171:5:
```
    |
171 |     meta.homepage = "https://github.com/kakounedotcom/prelude.kak/";
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/applications/editors/kakoune/plugins/generated.nix:27:5:
```
   |
27 |     meta.homepage = "https://github.com/alexherbo2/auto-pairs.kak/";
   |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/applications/editors/kakoune/plugins/generated.nix:39:5:
```
   |
39 |     meta.homepage = "https://github.com/kakounedotcom/connect.kak/";
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:171:5:
```
    |
171 |     meta.homepage = "https://github.com/kakounedotcom/prelude.kak/";
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:27:5:
```
   |
27 |     meta.homepage = "https://github.com/alexherbo2/auto-pairs.kak/";
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:39:5:
```
   |
39 |     meta.homepage = "https://github.com/kakounedotcom/connect.kak/";
   |     ^
```
