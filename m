From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: validate kresd extraConfig syntax at build time
Date: Sun, 23 May 2021 15:31:39 +0000
Message-ID: <124155.c846581353@nixpkgs.nixlore.dev>
In-Reply-To: <124155@nixpkgs.nixlore.dev>
References: <124155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124155#issuecomment-846581353
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing is I am currently using coroutines to load a very big bocklist with policy.rpz off the main thread (not sure if it's the right term) so I really need lua.


> typos in variables are often not an error)

well in that case some amount of checks would be even more welcome...
