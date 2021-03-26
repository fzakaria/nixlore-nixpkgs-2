From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cri-o: 1.20.1 -> 1.21.0
Date: Fri, 26 Mar 2021 16:51:12 +0000
Message-ID: <117468.c808368062@nixpkgs.nixlore.dev>
In-Reply-To: <117468@nixpkgs.nixlore.dev>
References: <117468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117468#issuecomment-808368062
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Do we need to fetch different sources for different arches?
> 
> No, usually not. How are those hashes being calculated?

after cloning the repo and doing some cleanup the directory is converted into a fixed output derivation IIRC.
