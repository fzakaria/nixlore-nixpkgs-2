From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] phpExtensions.opcache: fix test environment for darwin
Date: Wed, 08 Feb 2023 01:38:51 +0000
Message-ID: <215220.c1421809580@nixpkgs.nixlore.dev>
In-Reply-To: <215220@nixpkgs.nixlore.dev>
References: <215220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215220#issuecomment-1421809580
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test is still failing on darwin:
```
FAIL Blacklist (with glob, quote and comments) [tests/blacklist.phpt] 
```
