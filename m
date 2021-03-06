From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cython: 0.29.21 -> 0.29.22, backport Cython 3.0 trashcan support
Date: Sat, 06 Mar 2021 11:03:38 +0000
Message-ID: <115200.c791913322@nixpkgs.nixlore.dev>
In-Reply-To: <115200@nixpkgs.nixlore.dev>
References: <115200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115200#issuecomment-791913322
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deal! This patch is two years old, was made for Cython 0.29.5 and hasn't bitrotted yet, so I think it's unlikely to ever block Cython (well, until Cython 3.0 gets released, at which point the patch should be removed). But if it happens I'll update the patch.
