From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Heroic white screens seconds after launch
Date: Fri, 08 Sep 2023 02:09:55 +0000
Message-ID: <253887.c1710978966@nixpkgs.nixlore.dev>
In-Reply-To: <253887@nixpkgs.nixlore.dev>
References: <253887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253887#issuecomment-1710978966
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've already tried running heroic from a terminal and weirdly, there's absolutely no error that shows up. Which makes me think it's a purely front-end error given heroic uses electron.

1. Yes, I do.
2. Wayland KDE
3. Nvidia. My driver setup is contained in [this file](https://github.com/GetPsyched/nix-config/blob/master/system/nvidia.nix)

Yeah, that makes sense. But how do I make sure it's always installed on my system? Do I have to run `appimage-run <the-image>` every single time I need to launch?
