From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: Runescape (3)
Date: Sat, 22 May 2021 21:21:20 +0000
Message-ID: <124069.c846465007@nixpkgs.nixlore.dev>
In-Reply-To: <124069@nixpkgs.nixlore.dev>
References: <124069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124069#issuecomment-846465007
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't play RuneScape, but I have it packaged in my [NUR repo](https://github.com/nix-community/nur-combined/blob/master/repos/metadark/pkgs/games/runescape-launcher/default.nix). The problem is that I have to frequently update the hash since it's constantly changing in the debian repo. I'm not sure if we want to include this in nixpkgs because it will almost always be broken due to the constant hash changes.
