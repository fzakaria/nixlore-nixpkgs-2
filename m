From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A question about search.nixos.org
Date: Mon, 15 Nov 2021 19:52:09 +0000
Message-ID: <146173.c969263601@nixpkgs.nixlore.dev>
In-Reply-To: <146173@nixpkgs.nixlore.dev>
References: <146173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146173#issuecomment-969263601
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The search has its own repo at https://github.com/NixOS/nixos-search, and we found an issue discussing the API for the search: https://github.com/NixOS/nixos-search/issues/296
Apparently, it's mostly just base ElasticSearch, which has an existing API doc. Hopefully the comments there help you out!
