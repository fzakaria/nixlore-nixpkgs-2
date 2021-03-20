From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nawk: 20180827 -> unstable-2021-02-15, fix noweb and nawk cross-complation
Date: Sat, 20 Mar 2021 16:01:18 +0000
Message-ID: <114657.c803388580@nixpkgs.nixlore.dev>
In-Reply-To: <114657@nixpkgs.nixlore.dev>
References: <114657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114657#issuecomment-803388580
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> has someone tested this with `icon-lang = null`?

overriding packages to null is something we try to not introduce anymore. Boolean flags are preferred. 

Edit:

It compiles.
