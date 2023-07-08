From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] gifsicle: 1.93 -> 1.94
Date: Sat, 08 Jul 2023 07:29:03 +0000
Message-ID: <242208.c1626895703@nixpkgs.nixlore.dev>
In-Reply-To: <242208@nixpkgs.nixlore.dev>
References: <242208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242208#issuecomment-1626895703
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fixes CVE-2023-36193 and the changes between 1.93 and 1.94 look reasonable.

https://github.com/kohler/gifsicle/compare/v1.93...v1.94
