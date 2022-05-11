From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.prisma: package tests to validate binary interop
Date: Wed, 11 May 2022 12:58:09 +0000
Message-ID: <172563.c1123728879@nixpkgs.nixlore.dev>
In-Reply-To: <172563@nixpkgs.nixlore.dev>
References: <172563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172563#issuecomment-1123728879
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, is there a nice way to get tools like `npm` in scope in the tests? The `prisma generate` command invokes npm...
