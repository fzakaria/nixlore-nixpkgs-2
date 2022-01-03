From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] llvmPackages_*.clang: stop passing LLVM_CONFIG_PATH unnecessarily
Date: Mon, 03 Jan 2022 17:19:30 +0000
Message-ID: <153340.c1004237799@nixpkgs.nixlore.dev>
In-Reply-To: <153340@nixpkgs.nixlore.dev>
References: <153340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153340#issuecomment-1004237799
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't this needed for mesa cross-compilation?

Edit: oh, it's only for clang. Then I guess it isn't needed.
