From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/usb-modeswitch: Rename module from usbWwan
Date: Wed, 26 Jul 2023 01:22:47 +0000
Message-ID: <244572.c1650824035@nixpkgs.nixlore.dev>
In-Reply-To: <244572@nixpkgs.nixlore.dev>
References: <244572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244572#issuecomment-1650824035
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried my take on an updated Option Description.

Very nice!

> Also, I am of the Opinion that this Option should be enabled by default (at minimum for the install iso).

Separate PR please. This PR is good to go as-is, but we need to open up for discussion when changing defaults. FWIW, I also think we should make this default to on.
