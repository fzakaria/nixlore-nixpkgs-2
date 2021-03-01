From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dogecoin: 1.14.2 -> 1.14.3
Date: Mon, 01 Mar 2021 18:06:46 +0000
Message-ID: <114769.c788154863@nixpkgs.nixlore.dev>
In-Reply-To: <114769@nixpkgs.nixlore.dev>
References: <114769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114769#issuecomment-788154863
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/zpx928rkkz89yh4z8j3n3vxvy2hkrzbw-dogecoin-1.14.3.drv' failed with exit code 1;
       last 10 log lines:
       > checking for uic-qt5... no
       > checking for uic5... no
       > checking for uic... /nix/store/539h9lcwc1xy17b5wb42xx965nfjkwj4-qtbase-5.12.10-dev/bin/uic
       > checking for rcc-qt5... no
       > checking for rcc5... no
       > checking for rcc... /nix/store/539h9lcwc1xy17b5wb42xx965nfjkwj4-qtbase-5.12.10-dev/bin/rcc
       > checking for lrelease-qt5... no
       > checking for lrelease5... no
       > checking for lrelease... no
       > configure: error: LRELEASE not found
       For full logs, run 'nix log /nix/store/zpx928rkkz89yh4z8j3n3vxvy2hkrzbw-dogecoin-1.14.3.drv'.
```
