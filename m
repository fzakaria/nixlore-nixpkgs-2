From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: 0.3.13 -> 0.3.15
Date: Fri, 14 May 2021 17:08:21 +0000
Message-ID: <122035.c841380166@nixpkgs.nixlore.dev>
In-Reply-To: <122035@nixpkgs.nixlore.dev>
References: <122035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122035#issuecomment-841380166
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm finding that building `openblasCompat` from this is causing my darwin machine, which has a setup _very much_ like hydra's, to hang. Hope it doesn't have the same effect on hydra. Not that it's ultimately the fault of _this package_, I think.
