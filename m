From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: warn about use of stdenv.glibc
Date: Wed, 11 May 2022 04:36:42 +0000
Message-ID: <172391.r968667059@nixpkgs.nixlore.dev>
In-Reply-To: <172391@nixpkgs.nixlore.dev>
References: <172391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172391#pullrequestreview-968667059
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nothing stands out to me, and at least it's not a regression if you fail to replace glibc with stdenv.cc.libc in some places, I guess.

Some small comments, but no blockers.

Reviewed-by: Mindavi <Mindavi@users.noreply.github.com>
