From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.05] hedgedoc: apply patch for CVE-2023-38487
Date: Mon, 31 Jul 2023 00:46:05 +0000
Message-ID: <246274.c1657333620@nixpkgs.nixlore.dev>
In-Reply-To: <246274@nixpkgs.nixlore.dev>
References: <246274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246274#issuecomment-1657333620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are missing two patch releases with other fixes which we should backport instead of this.

The package rework should be completely ignorable for most people and unless you overlaying hedgedoc I don't see how it could break things.
