From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotman: 0.3.0 -> 0.4.0
Date: Tue, 07 Feb 2023 01:27:02 +0000
Message-ID: <215015.c1420036165@nixpkgs.nixlore.dev>
In-Reply-To: <215015@nixpkgs.nixlore.dev>
References: <215015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215015#issuecomment-1420036165
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> that seems like an upstream issue

https://git.sr.ht/~whynothugo/shotman/tree/main/item/Cargo.toml#L12
It is possible to just patch it with substituteInPlace.
