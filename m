From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] spacenav: init package and module
Date: Wed, 05 Aug 2020 21:45:16 +0000
Message-ID: <94234.c669529301@nixpkgs.nixlore.dev>
In-Reply-To: <94234@nixpkgs.nixlore.dev>
References: <94234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94234#issuecomment-669529301
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have also added a service, which is currently run as root :( but I couldn't get it working otherwise.

It also turns out it works as a joystick out of the box, if you disable the mouse functionality, in which case you can just use the joystick input for OpenSCAD, though sadly not for blender.
