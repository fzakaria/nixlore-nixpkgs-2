From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile_3_0: 3.0.7 -> 3.0.8
Date: Sat, 19 Feb 2022 23:51:41 +0000
Message-ID: <160051.c1046126279@nixpkgs.nixlore.dev>
In-Reply-To: <160051@nixpkgs.nixlore.dev>
References: <160051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160051#issuecomment-1046126279
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, that's useful. We probably need to flip off lto support for this mix of toolchain and inker.
