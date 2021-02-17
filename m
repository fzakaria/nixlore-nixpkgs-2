From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Wed, 17 Feb 2021 01:06:07 +0000
Message-ID: <112095.c780221954@nixpkgs.nixlore.dev>
In-Reply-To: <112095@nixpkgs.nixlore.dev>
References: <112095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112095#issuecomment-780221954
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have no idea but I would assume that PR would be merged into the next `staging` cycle first and would then progress to `staging-next` and then `master` at some point.

While staging can continuously receive new merges, staging-next has a cycle where it picks up changes from staging to stabilize them so they can be merged into master.
