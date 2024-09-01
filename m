From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn2nix: `pkgsCross.aarch64-multiplatform.yarn2nix` fails to build
Date: Sun, 01 Sep 2024 07:13:32 +0000
Message-ID: <216061.c2323205118@nixpkgs.nixlore.dev>
In-Reply-To: <216061@nixpkgs.nixlore.dev>
References: <216061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216061#issuecomment-2323205118
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yarn2nix is deprecated, see https://github.com/NixOS/nixpkgs/issues/324246 . If you want to talk about cross compilation support in general for yarn packages that's legitimate, but there is no point in discussing it in Nixpkgs' sphere when it is not clear if the Yarn ecosystem even supports that in principal. In either case, I'm closing this issue so this should be discussed in a separate, more concise issue.
