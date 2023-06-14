From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc12: mark broken for MIPS64 with unspecified ABI
Date: Wed, 14 Jun 2023 17:17:25 +0000
Message-ID: <237780.c1591688421@nixpkgs.nixlore.dev>
In-Reply-To: <237780@nixpkgs.nixlore.dev>
References: <237780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237780#issuecomment-1591688421
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gcc.gnu.org/git/?p=gcc.git;a=commitdiff;h=e08835fd3a4a6559b79c26db9b18df0e838d943e looks like a good candidate, added in gcc-13+ (did not test yet).
