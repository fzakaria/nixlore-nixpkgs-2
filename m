From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/usb-modeswitch: Rename module from usbWwan
Date: Fri, 21 Jul 2023 02:37:58 +0000
Message-ID: <244572.r1540383357@nixpkgs.nixlore.dev>
In-Reply-To: <244572@nixpkgs.nixlore.dev>
References: <244572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244572#pullrequestreview-1540383357
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use `mkRenamedOptionModule` to ensure a smooth transition for existing users.
