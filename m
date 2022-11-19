From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: 10.2.1 -> 10.2.2
Date: Sat, 19 Nov 2022 17:00:00 +0000
Message-ID: <201918.c1320924767@nixpkgs.nixlore.dev>
In-Reply-To: <201918@nixpkgs.nixlore.dev>
References: <201918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201918#issuecomment-1320924767
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please unpin protobuf from 3.17 so we can remove it.

https://github.com/NationalSecurityAgency/ghidra/commit/9a9e31b1b5b5080479f204aaea1c7cd5c1f3e46d
is in 10.2

 cc #193370
