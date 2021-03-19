From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: module request: usb-modeswitch module
Date: Fri, 19 Mar 2021 23:51:12 +0000
Message-ID: <116979.c803196346@nixpkgs.nixlore.dev>
In-Reply-To: <116979@nixpkgs.nixlore.dev>
References: <116979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116979#issuecomment-803196346
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like we have one:

https://github.com/NixOS/nixpkgs/blob/27746002e1119c5871424bffec11fdbcb0644c4c/nixos/modules/hardware/usb-wwan.nix#L15

it also applies to regular wifi adapters as well. I will leave this open until I've added `usb-modeswitch` to this modules description so its more discoverable.
