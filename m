From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman: 9.1.4 -> 9.2.0
Date: Mon, 29 Nov 2021 21:40:23 +0000
Message-ID: <147845.c982048670@nixpkgs.nixlore.dev>
In-Reply-To: <147845@nixpkgs.nixlore.dev>
References: <147845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147845#issuecomment-982048670
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spacefrogg 

> 1. Please run the file through `nixpkgs-fmt`.

Done in e44b3dfbcc61cdf8b1a7297a6d1a81f4a30677e8

> 2. Change `meta.homepage` to `https://www.postman.com/`, as the current is only a referrer.

Done in 4e84d0b23bece94be8f517de278915fea489f2d2

> 3. Add the pre- and post-hooks to `installPhase`.

Done in 59162499fc2058e827ce64c433abba185be3f91f.

Why was it important/suggested to do 3.?
