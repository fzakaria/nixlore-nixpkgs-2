From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opa, monotoneViz: migrate to OCaml 4.05
Date: Wed, 11 Jan 2023 04:19:20 +0000
Message-ID: <210144.c1378222636@nixpkgs.nixlore.dev>
In-Reply-To: <210144@nixpkgs.nixlore.dev>
References: <210144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210144#issuecomment-1378222636
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `ekrhyper` doesn't build against 4.05; we should consider marking it broken if no-one is willing to make another patch.

[edit: also, the source tarball no longer exists so it's fairly safe to say it's no longer maintained.]

pinging @raskin
