From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/top-level: change extraDependencies from packages to paths
Date: Mon, 12 Jun 2023 11:08:43 +0000
Message-ID: <237259.c1587109577@nixpkgs.nixlore.dev>
In-Reply-To: <237259@nixpkgs.nixlore.dev>
References: <237259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237259#issuecomment-1587109577
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `pathInStore`.

I'm not sure `extraPaths` is less ambiguous than `extraDependencies` so I've left the option name alone.
