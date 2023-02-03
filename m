From: "jamesward" <jamesward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Outdated package: jetbrains.idea-ultimate
Date: Fri, 03 Feb 2023 21:54:38 +0000
Message-ID: <212996.c1416448911@nixpkgs.nixlore.dev>
In-Reply-To: <212996@nixpkgs.nixlore.dev>
References: <212996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212996#issuecomment-1416448911
X-GitHub-Login: jamesward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Sure enough. I didn't realize I had to do a `sudo nix-channel --update` (likely due to how I use unstable for this package) instead of just the usual `sudo nixos-rebuild switch --upgrade`

Really appreciate the help!
