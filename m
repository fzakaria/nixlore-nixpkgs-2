From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_coconut:_1.4.3_=E2=86=92_1.5.0?=
Date: Sat, 16 Oct 2021 18:47:04 +0000
Message-ID: <141783.rc730298845@nixpkgs.nixlore.dev>
In-Reply-To: <141783.rc730297266@nixpkgs.nixlore.dev>
References: <141783@nixpkgs.nixlore.dev> <141783.rc730297266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141783#discussion_r730298845
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coconut/default.nix b/pkgs/development/python-modules/coconut/default.nix
> @@ -1,47 +1,25 @@
> [...]
> -, ipykernel
> -, mypy
> -, pygments
>  , pytestCheckHook
> -, prompt-toolkit
> -, tkinter
> -, watchdog
> +, pythonPackages

Amended, thanks for reviewing.
