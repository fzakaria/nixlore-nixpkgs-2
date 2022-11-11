From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_11: Fix cross-compilation for i686
Date: Fri, 11 Nov 2022 09:25:31 +0000
Message-ID: <196008.c1311445008@nixpkgs.nixlore.dev>
In-Reply-To: <196008@nixpkgs.nixlore.dev>
References: <196008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196008#issuecomment-1311445008
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that was something else that worried me when I saw this PR. Changes like this need to be applied to all applicable LLVM versions.
