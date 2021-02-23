From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.rubbersheep.gi: init at 0.2.11
Date: Tue, 23 Feb 2021 17:27:33 +0000
Message-ID: <114146.c784369705@nixpkgs.nixlore.dev>
In-Reply-To: <114146@nixpkgs.nixlore.dev>
References: <114146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114146#issuecomment-784369705
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114146` at d84d31b9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- vscode-extensions.rubbersheep.gi <https://gist.github.com/89f1a119d7be42e7340600218c614e8b>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vscode-extensions/default.nix:617:9:
```
    |
617 |         meta = {
    |         ^
```
