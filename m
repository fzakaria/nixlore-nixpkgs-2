From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Faulty hashes in openjdk8 prevent build of bazel
Date: Sun, 13 Dec 2020 19:47:23 +0000
Message-ID: <106381.c744058664@nixpkgs.nixlore.dev>
In-Reply-To: <106381@nixpkgs.nixlore.dev>
References: <106381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106381#issuecomment-744058664
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the main problem is that aarch64 sources are not release via osci.io which so basically the problem for aarch64 would remain the same.
