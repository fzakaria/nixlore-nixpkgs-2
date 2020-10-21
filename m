From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc:8.10.2Binary bootstrap for 8.8 on aarch64 (NixOS#97407)
Date: Wed, 21 Oct 2020 22:11:46 +0000
Message-ID: <101214.c713906325@nixpkgs.nixlore.dev>
In-Reply-To: <101214@nixpkgs.nixlore.dev>
References: <101214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101214#issuecomment-713906325
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @cdepillabout! I've added the comments that hopefully clarify/warn about the several different aarch64 quirks and verified it still doesn't change the x86_64 hashes and has the same aarch64 hashes from the initial push.
