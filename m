From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pydantic-core: init at 2.1.3
Date: Mon, 10 Jul 2023 00:47:30 +0000
Message-ID: <242543.rc1257592358@nixpkgs.nixlore.dev>
In-Reply-To: <242543.rc1257566245@nixpkgs.nixlore.dev>
References: <242543@nixpkgs.nixlore.dev> <242543.rc1257566245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242543#discussion_r1257592358
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typing-extensions/default.nix b/pkgs/development/python-modules/typing-extensions/default.nix

Local `nixpkgs-review` failed on `pythonRelaxDepsHook`.... Need to investigate more.

```
/nix/...-python-relax-deps-hook/.../setup-hook: line 78: pushd: dist: No such file or directory
```
