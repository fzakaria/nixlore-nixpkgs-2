From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jax: fix build when testing against jaxlibWithCuda
Date: Sat, 16 Apr 2022 02:24:28 +0000
Message-ID: <168707.c1100511932@nixpkgs.nixlore.dev>
In-Reply-To: <168707@nixpkgs.nixlore.dev>
References: <168707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168707#issuecomment-1100511932
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok just pushed https://github.com/NixOS/nixpkgs/commit/cb7b514703ec672d935ef19a38238f705cec4f1c which uses the patch instead of disabling the test. Should be ready to go now.
