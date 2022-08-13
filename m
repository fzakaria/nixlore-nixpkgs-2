From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.62.1 -> 1.63.0
Date: Sat, 13 Aug 2022 12:41:49 +0000
Message-ID: <186151.c1214150829@nixpkgs.nixlore.dev>
In-Reply-To: <186151@nixpkgs.nixlore.dev>
References: <186151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186151#issuecomment-1214150829
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, good call! https://github.com/google/evcxr/commit/a7e7580acaee82693ddcb9affcb37f9f6bd72bd6 looks like a fix. Proposed  https://github.com/NixOS/nixpkgs/pull/186442 update to `0.13.0` which fixes all test faiiures for me.
