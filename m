From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gcc: fix libgccjit cross
Date: Thu, 15 Jun 2023 19:49:30 +0000
Message-ID: <217874.c1593630728@nixpkgs.nixlore.dev>
In-Reply-To: <217874@nixpkgs.nixlore.dev>
References: <217874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217874#issuecomment-1593630728
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Latest push should work.~ apparently not quite there yet.

The patch needs to go upstream first, and there's some minor cleanup to do.

@ofborg build pkgsCross.aarch64-multiplatform.libgccjit
