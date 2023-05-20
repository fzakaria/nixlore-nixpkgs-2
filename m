From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.bin.core-big: fix CVE-2023-32700
Date: Sat, 20 May 2023 17:25:25 +0000
Message-ID: <233000.c1555956782@nixpkgs.nixlore.dev>
In-Reply-To: <233000@nixpkgs.nixlore.dev>
References: <233000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233000#issuecomment-1555956782
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Definitely appears to address the test case provided in https://tug.org/~mseven/luatex.html on x86_64 linux and macos 10.15 for `texlive.combined.scheme-full`
