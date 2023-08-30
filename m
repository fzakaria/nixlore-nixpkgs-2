From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got: 0.91 -> 0.92
Date: Wed, 30 Aug 2023 08:28:37 +0000
Message-ID: <252207.c1698723812@nixpkgs.nixlore.dev>
In-Reply-To: <252207@nixpkgs.nixlore.dev>
References: <252207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252207#issuecomment-1698723812
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good to me overall, @wahjava 👍
> 
> Is there anything additional needed in order to integrate gotd into NixOS?

I've not tested `gotd`, but I guess some NixOS module to setup that service, akin to  e.g. `services.gitea`.
