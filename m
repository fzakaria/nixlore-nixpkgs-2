From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: pack relative ELF relocations
Date: Mon, 14 Dec 2026 00:12:55 +0000
Message-ID: <567850.c7683301606@nixpkgs.nixlore.dev>
In-Reply-To: <567850@nixpkgs.nixlore.dev>
References: <567850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567850#issuecomment-7683301606
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had mentioned this before, but can we test that Firefox doesn't blow up? It has the elfhack for rela which does roughly the same thing as relr.
