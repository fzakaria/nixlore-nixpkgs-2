From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_3: build with rust support
Date: Fri, 26 May 2023 22:40:37 +0000
Message-ID: <234311.r1447030429@nixpkgs.nixlore.dev>
In-Reply-To: <234311@nixpkgs.nixlore.dev>
References: <234311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234311#pullrequestreview-1447030429
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks pretty good to me!

How is the error behavior in case the Linux build system doesn't like the provided Rust toolchain? Does it error out or does it silently drop the Rust options?

Reviewed-by: blitz <blitz@users.noreply.github.com>
