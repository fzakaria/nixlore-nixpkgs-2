From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onionshare: 2.3.3 -> 2.4
Date: Wed, 29 Sep 2021 08:24:00 +0000
Message-ID: <139606.rc718271764@nixpkgs.nixlore.dev>
In-Reply-To: <139606.patch.c3b4c9b9c3fc@nixpkgs.nixlore.dev>
References: <139606@nixpkgs.nixlore.dev> <139606.patch.c3b4c9b9c3fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139606#discussion_r718271764
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/onionshare/default.nix b/pkgs/applications/networking/onionshare/default.nix
> @@ -12,6 +12,7 @@
>    psutil,
>    pyqt5,
>    pycrypto,
> +  pynacl,
>    pyside2,
>    pytestCheckHook,
>    qrcode,

```suggestion
, psutil
, pyqt5
, pycrypto
, pynacl
, pyside2
, pytestCheckHook
, qrcode
```
