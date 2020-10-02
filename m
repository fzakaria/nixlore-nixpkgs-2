From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: use gold linker to speedup build
Date: Fri, 02 Oct 2020 13:51:00 +0000
Message-ID: <98331.c702745772@nixpkgs.nixlore.dev>
In-Reply-To: <98331@nixpkgs.nixlore.dev>
References: <98331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98331#issuecomment-702745772
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is `--enable-linker=lld` also possible.
How PGO/LTO would affect on build machine requirements btw?
