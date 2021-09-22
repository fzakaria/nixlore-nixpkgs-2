From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 106: libspf2-1.2.10: 1 advisory [9.8]
Date: Wed, 22 Sep 2021 12:50:28 +0000
Message-ID: <138683.c924899453@nixpkgs.nixlore.dev>
In-Reply-To: <138683@nixpkgs.nixlore.dev>
References: <138683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138683#issuecomment-924899453
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There hasn't been a release since the CVE was discovered so we need to add the fixing commit as a patch. We have [forked](https://github.com/helsinki-systems/libspf2) the library to also apply more fixes from other PRs that were unmerged.
