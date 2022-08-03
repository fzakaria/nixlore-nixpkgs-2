From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib: fix darwin build
Date: Wed, 03 Aug 2022 23:57:40 +0000
Message-ID: <184395.c1204594847@nixpkgs.nixlore.dev>
In-Reply-To: <184395@nixpkgs.nixlore.dev>
References: <184395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184395#issuecomment-1204594847
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On ofborg it failed to build `aarch64-darwin`, and not due to timeout, some table gen issue.
