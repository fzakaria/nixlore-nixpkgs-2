From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cc-wrappers should unconditionally provide target prefixed tools ${target}-gcc to shadow unwrapped bianries.
Date: Sat, 16 Jul 2022 12:36:28 +0000
Message-ID: <178802.c1186173934@nixpkgs.nixlore.dev>
In-Reply-To: <178802@nixpkgs.nixlore.dev>
References: <178802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178802#issuecomment-1186173934
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proposed fix as https://github.com/NixOS/nixpkgs/pull/181724. Fixes at least `radare2`.
