From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: add GitHub only r packages
Date: Mon, 23 Aug 2021 23:42:05 +0000
Message-ID: <93883.c904208909@nixpkgs.nixlore.dev>
In-Reply-To: <93883@nixpkgs.nixlore.dev>
References: <93883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93883#issuecomment-904208909
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am starting a hydra job for r-updates but it seems that Hydra's config causes it to check out @peti's `r-updates` branch which is somewhat stale, and I don't have permission to edit the config. Should this be changed to point to my own `r-updates` (or `nixpkgs`'s [a bit less plausibly])?

Haskell's update branch is off NixOS/nixpkgs, so maybe we should be the same?
