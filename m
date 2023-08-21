From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb-bin: 23.1.7 -> 23.1.8
Date: Mon, 21 Aug 2023 13:24:36 +0000
Message-ID: <250442.c1686325691@nixpkgs.nixlore.dev>
In-Reply-To: <250442@nixpkgs.nixlore.dev>
References: <250442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250442#issuecomment-1686325691
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We'll probably need to package from source to support darwin, maybe the packaging got easier?

https://github.com/NixOS/nixpkgs/pull/152626#issuecomment-1424217447

I tried updating the `cockroachdb` package 2 times I think. This comment explains some of the difficulties surrounding building from source.
