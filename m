From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "release.nix: add aarch64-darwin as a supportedSystem"
Date: Mon, 31 May 2021 12:51:04 +0000
Message-ID: <125076.c851469743@nixpkgs.nixlore.dev>
In-Reply-To: <125076@nixpkgs.nixlore.dev>
References: <125076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125076#issuecomment-851469743
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll defer to @grahamc, who has the most ownership over Hydra issues. I would just like a jobset on master/stable which will target aarch64-darwin, so that users aren't constantly building leaf packages.
