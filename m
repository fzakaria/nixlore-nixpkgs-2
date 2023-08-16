From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netlify-cli: use buildNpmPackage
Date: Wed, 16 Aug 2023 21:20:00 +0000
Message-ID: <243664.c1681285556@nixpkgs.nixlore.dev>
In-Reply-To: <243664@nixpkgs.nixlore.dev>
References: <243664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243664#issuecomment-1681285556
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/node:

Do you have any recommendations for how to install packages that include running `npm install` on nested directories? Could the cache be constructed from multiple package-lock.json files?
