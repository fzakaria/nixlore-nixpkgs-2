From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: do not install sys-include headers for cross-compilers.
Date: Wed, 26 Jul 2023 15:45:23 +0000
Message-ID: <219811.c1652079785@nixpkgs.nixlore.dev>
In-Reply-To: <219811@nixpkgs.nixlore.dev>
References: <219811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219811#issuecomment-1652079785
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another regression manifested itself: https://github.com/NixOS/nixpkgs/issues/245455

Proposed the revert in https://github.com/NixOS/nixpkgs/pull/245550
