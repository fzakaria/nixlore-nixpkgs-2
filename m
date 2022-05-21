From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbitcoin: fix gcc11 compilation by patch
Date: Sat, 21 May 2022 19:04:28 +0000
Message-ID: <173915.c1133753130@nixpkgs.nixlore.dev>
In-Reply-To: <173915@nixpkgs.nixlore.dev>
References: <173915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173915#issuecomment-1133753130
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I'd usually address such a simple change with a small `sed` command in the `postPatch` phase, but each to their own.
