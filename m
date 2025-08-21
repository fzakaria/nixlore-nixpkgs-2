From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git immediately dies on aarch64-darwin
Date: Thu, 21 Aug 2025 01:03:26 +0000
Message-ID: <208951.c3208588617@nixpkgs.nixlore.dev>
In-Reply-To: <208951@nixpkgs.nixlore.dev>
References: <208951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208951#issuecomment-3208588617
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw, this seems to be some Major Apple Nonsense, and apparently zld did this hack to fix it in their linker https://github.com/michaeleisel/zld/commit/c582f8499fd4c875f73b536ecdab3335279f56fe
