From: "mcbloch" <mcbloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: 0.5.4 -> 0.5.7
Date: Sat, 29 Jan 2022 20:50:03 +0000
Message-ID: <152790.c1024983859@nixpkgs.nixlore.dev>
In-Reply-To: <152790@nixpkgs.nixlore.dev>
References: <152790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152790#issuecomment-1024983859
X-GitHub-Login: mcbloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [The 0.5.7 release](https://github.com/logseq/logseq/releases/tag/0.5.7) is marked as pre-release so I am not sure if this is ready.
> 
> When I tested #145848 I noticed the upstream can re-tag their versions (and causing [hash mismatch](https://github.com/NixOS/nixpkgs/runs/4232838106)), so I think I will probably wait longer for this just to be safe.

Version `0.5.6` is not marked as pre-release. Maybe the upgrade could be first to that version. There is a huge performance issue on the current packaged version `0.5.4` that makes it difficult to use.
