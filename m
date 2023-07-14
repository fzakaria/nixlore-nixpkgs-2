From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build2: use lld from llvm 16 to link on darwin
Date: Fri, 14 Jul 2023 08:41:21 +0000
Message-ID: <243367.c1635513302@nixpkgs.nixlore.dev>
In-Reply-To: <243367@nixpkgs.nixlore.dev>
References: <243367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243367#issuecomment-1635513302
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `lld` from `llvmPackages_16` does the trick! Thank you for all the help.
