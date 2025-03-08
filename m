From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: gnome-mobile / gnome-shell-mobile / "GNOME Shell Mobile"
Date: Sat, 08 Mar 2025 20:35:34 +0000
Message-ID: <191711.c2708478811@nixpkgs.nixlore.dev>
In-Reply-To: <191711@nixpkgs.nixlore.dev>
References: <191711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191711#issuecomment-2708478811
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I made an overlay for gnome-mobile: https://github.com/chuangzhu/nixpkgs-gnome-mobile. It worked really well in the past week on my oneplus-enchilada. I'm supposed to maintain this overlay until these patches got upstreamed to mainline gnome-shell.
> 
> Running your overlay on my Librem 5. Looks nice!
> 
> I do not have sound in (phone)calls, but that is the same with vanilla Gnome, and with Phosh. Something Pipewire I think.

I forgot what it was called (starts with a W and is 3 letters total), but it's a program specifically designed to pipe your sinks from and into the modem. By default the modem will just be exposed onto ALSA (as a speaker and microphone) and you're on your own in terms of actually handling what you do with them.
