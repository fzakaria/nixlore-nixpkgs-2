From: "AlanBlanchet" <AlanBlanchet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-shell hangs occasionally during alt-tab
Date: Sat, 23 Dec 2023 09:38:26 +0000
Message-ID: <207539.c1868253722@nixpkgs.nixlore.dev>
In-Reply-To: <207539@nixpkgs.nixlore.dev>
References: <207539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207539#issuecomment-1868253722
X-GitHub-Login: AlanBlanchet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I have a screenshot of the bug. My screen get's stuck on this window... I can't do anything and have to hold the power button to restart...
Edit : I can press ALT+F3, login, enter `killall -3 gnome-shell`, ALT+F2 and the window causing the problem should have closed.

And it's happening more occasionaly I believe.

I'm on Ubuntu 22.04.3 LTS.
I'm using X11 as windowing system.
I have an RTX 2070 Mobile.
I'm using Gnome 42.9

![IMG20231223103308.jpg](https://github.com/NixOS/nixpkgs/assets/22567306/845e6251-47b6-4b12-9c9e-4909c006b7bd)
