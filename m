From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] llvmPackages_latest: 14 -> 15
Date: Tue, 21 Feb 2023 23:17:54 +0000
Message-ID: <213202.c1439217763@nixpkgs.nixlore.dev>
In-Reply-To: <213202@nixpkgs.nixlore.dev>
References: <213202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213202#issuecomment-1439217763
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I'm waiting on Hydra to confirm but I _think_ all the new failures caused by this PR have been resolved.

How should we proceed from here? Should we have Hydra test `*-darwin` next or is it time to rebase and merge into `staging`, etc.
