From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sat, 13 Mar 2021 12:07:48 +0000
Message-ID: <115435.c798256823@nixpkgs.nixlore.dev>
In-Reply-To: <115435@nixpkgs.nixlore.dev>
References: <115435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115435#issuecomment-798256823
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

modemmanager failure related to libqmi-glib
```
configure: error: Couldn't find libqmi-glib >= 1.26.0. Install it, or otherwise configure using --without-qmi to disable QMI support.
builder for '/nix/store/ck5mfd3n51mqlmclv206ids1ll1daiiy-modem-manager-1.14.10.drv' failed with exit code 1
```
https://hydra.nixos.org/build/138722971 cc @jtojnar
