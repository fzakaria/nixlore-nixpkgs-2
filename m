From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildGoModule`: Binaries are not stripped by default. Proposal to add `-s -w` ldflags by default
Date: Sun, 24 Jul 2022 22:36:01 +0000
Message-ID: <177698.c1193407429@nixpkgs.nixlore.dev>
In-Reply-To: <177698@nixpkgs.nixlore.dev>
References: <177698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177698#issuecomment-1193407429
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the PR: https://github.com/NixOS/nixpkgs/pull/182743

I still need to recheck what other distros are doing in case there are reasons not to do this and check for breakage in packages.
