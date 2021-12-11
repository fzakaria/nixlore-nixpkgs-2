From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: enable ozone via $NIXOS_OZONE_WL
Date: Sat, 11 Dec 2021 18:56:57 +0000
Message-ID: <147557.c991748748@nixpkgs.nixlore.dev>
In-Reply-To: <147557@nixpkgs.nixlore.dev>
References: <147557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147557#issuecomment-991748748
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Synthetica9 The xwayland=null made it crash somehow. I incorporated your changes to the test (thanks!) and I instead overrode the DISPLAY variable to be sure.
> 
> Seems to be working now :)

Okay, that's a great workaround! LGTM then.
