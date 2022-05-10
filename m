From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: electron,google-chrome: Ozone/Wayland is broken
Date: Tue, 10 May 2022 08:36:18 +0000
Message-ID: <158175.c1122097577@nixpkgs.nixlore.dev>
In-Reply-To: <158175@nixpkgs.nixlore.dev>
References: <158175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158175#issuecomment-1122097577
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure of this is related, but recently I get
``
[5036:0510/101840.222112:FATAL:platform_selection.cc(45)] Invalid ozone platform: wayland}}
fish: Job 1, 'signal-desktop' terminated by signal SIGTRAP (Trace or breakpoint trap)
``
when trying to start `signal-desktop`. I am on `xmonad` (Xorg).
