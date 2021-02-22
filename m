From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.dracula-theme.theme-dracula: init at 2.22.3
Date: Mon, 22 Feb 2021 21:07:23 +0000
Message-ID: <114032.c783675072@nixpkgs.nixlore.dev>
In-Reply-To: <114032@nixpkgs.nixlore.dev>
References: <114032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114032#issuecomment-783675072
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114032` at d4817985 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- vscode-extensions.dracula-theme.theme-dracula <https://gist.github.com/24fbeb39aa59693a1a6c76a7d5e65bfb>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vscode-extensions/default.nix:193:9:
```
    |
193 |         meta = with lib; {
    |         ^
```
