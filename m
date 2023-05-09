From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages: add script to remove attrs for aliases
Date: Tue, 09 May 2023 14:22:01 +0000
Message-ID: <230782.c1540226885@nixpkgs.nixlore.dev>
In-Reply-To: <230782@nixpkgs.nixlore.dev>
References: <230782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230782#issuecomment-1540226885
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to verify: you tested this by removing a package with a complex name like `@foo/buzbar`?

Yes, I tested it with `@nestjs/cli` before #229692 was merged
