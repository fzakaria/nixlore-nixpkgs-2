From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: (cross) invoke ungoogled-chromium via buildPackages
Date: Mon, 24 Apr 2023 06:49:32 +0000
Message-ID: <227710.c1519482668@nixpkgs.nixlore.dev>
In-Reply-To: <227710@nixpkgs.nixlore.dev>
References: <227710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227710#issuecomment-1519482668
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a bunch of smaller ones that can be reviewed (and potentially merged) separately from it.

The other reason I broke them up is in case this project creates problems down the line -- it will be easier to `git-bisect`.
