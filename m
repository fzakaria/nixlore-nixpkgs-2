From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [20.09] gitlab: 13.6.1 -> 13.6.7
Date: Wed, 17 Feb 2021 11:29:14 +0000
Message-ID: <113386.c780493530@nixpkgs.nixlore.dev>
In-Reply-To: <113386@nixpkgs.nixlore.dev>
References: <113386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113386#issuecomment-780493530
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you cherry-pick `3157904d4a9f1e83cea261542fc046b02152d712` into here, too? We're using `buildGoModule` on 20.09 too, so these files are unused.

This commit has already made it to release-20.09, at least `git cherry-pick` thinks so. So I think we are good here.
