From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: gnome-mobile / gnome-shell-mobile / "GNOME Shell Mobile"
Date: Sun, 17 Aug 2025 16:53:50 +0000
Message-ID: <191711.c3194507258@nixpkgs.nixlore.dev>
In-Reply-To: <191711@nixpkgs.nixlore.dev>
References: <191711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191711#issuecomment-3194507258
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I made an overlay for gnome-mobile: https://github.com/chuangzhu/nixpkgs-gnome-mobile. It worked really well in the past week on my oneplus-enchilada. I'm supposed to maintain this overlay until these patches got upstreamed to mainline gnome-shell.
> 
> Running your overlay on my Librem 5. Looks nice!
> 
> I do not have sound in (phone)calls, but that is the same with vanilla Gnome, and with Phosh. Something Pipewire I think.

The new work from postmarketos on a wireplumber plugin should fix this issue soon, but youll need to add the plugin.
