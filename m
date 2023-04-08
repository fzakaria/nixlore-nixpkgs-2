From: "ciferkey" <ciferkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin: add dataDir option
Date: Sat, 08 Apr 2023 18:16:33 +0000
Message-ID: <141367.c1500948751@nixpkgs.nixlore.dev>
In-Reply-To: <141367@nixpkgs.nixlore.dev>
References: <141367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141367#issuecomment-1500948751
X-GitHub-Login: ciferkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm interested in this as well. Currently the Sonarr, Radarr, Jackett, and Ombi services provide `dataDir`. Is the approach they use also usable here? 

https://github.com/NixOS/nixpkgs/blob/0040164e473509b4aee6aedb3b923e400d6df10b/nixos/modules/services/misc/sonarr.nix#L50-L53
