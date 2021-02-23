From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.usernamehw.errorlens: init at 3.2.4
Date: Tue, 23 Feb 2021 17:42:16 +0000
Message-ID: <114149.c784379757@nixpkgs.nixlore.dev>
In-Reply-To: <114149@nixpkgs.nixlore.dev>
References: <114149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114149#issuecomment-784379757
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114149` at d0731614 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- vscode-extensions.usernamehw.errorlens <https://gist.github.com/ea2a6faa21d0678b45cb61b6fdd20588>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vscode-extensions/default.nix:737:9:
```
    |
737 |         meta = {
    |         ^
```
