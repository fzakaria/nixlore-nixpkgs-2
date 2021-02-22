From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.formulahendry.code-runner: init at 0.11.2
Date: Mon, 22 Feb 2021 22:25:52 +0000
Message-ID: <114033.c783720232@nixpkgs.nixlore.dev>
In-Reply-To: <114033@nixpkgs.nixlore.dev>
References: <114033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114033#issuecomment-783720232
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114033` at 1978c9a3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- vscode-extensions.formulahendry.code-runner <https://gist.github.com/3a0ba17c040835e4d856b0db5e3f69a9>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vscode-extensions/default.nix:286:9:
```
    |
286 |         meta = {
    |         ^
```
