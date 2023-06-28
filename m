From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] new python population genetics modules
Date: Wed, 28 Jun 2023 15:20:36 +0000
Message-ID: <240183.c1611639192@nixpkgs.nixlore.dev>
In-Reply-To: <240183@nixpkgs.nixlore.dev>
References: <240183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240183#issuecomment-1611639192
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> should be ready once the checks pass

almost you still have the "[correct hashes for demes, demesdraw, msprime, newick, pyslim and tskit](https://github.com/NixOS/nixpkgs/pull/240183/commits/2ae8120f1845e8f8617adc302f351ba4a6ab4886)" commit and nixpkgs trys to have a atomic commit history,  since you are initializing all those packages in this pr you should remove that commit and just put the correct hashes in the specific commit. Sorry for the trouble.
