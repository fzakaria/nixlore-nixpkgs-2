From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/envfs: make mounts non-critical
Date: Mon, 08 May 2023 09:32:54 +0000
Message-ID: <230641.r1416465524@nixpkgs.nixlore.dev>
In-Reply-To: <230641@nixpkgs.nixlore.dev>
References: <230641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230641#pullrequestreview-1416465524
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Some services might fail because of this but it is definitely less critical than failing to mount a disk

Reviewed-by: SuperSandro2000 <SuperSandro2000@users.noreply.github.com>
