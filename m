From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc10: use gcc 9 patch of mcfgthread.patch to fix MinGW build
Date: Wed, 30 Dec 2020 07:05:56 +0000
Message-ID: <107918.c752353575@nixpkgs.nixlore.dev>
In-Reply-To: <107918@nixpkgs.nixlore.dev>
References: <107918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107918#issuecomment-752353575
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll close this then in favour of @matthewbauer's fix. @Ericson2314 Wouldn't it also be easy to forget to update the hash when updating `mfcgthreads-patches-repo.nix`?
