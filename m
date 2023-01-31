From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.66.1 -> 1.67.0
Date: Tue, 31 Jan 2023 22:47:10 +0000
Message-ID: <212811.c1411175742@nixpkgs.nixlore.dev>
In-Reply-To: <212811@nixpkgs.nixlore.dev>
References: <212811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212811#issuecomment-1411175742
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rust-lang/rust/issues/107334 looks related (rust-1.67 regressed in thin static archive handling, fixed in `master`).
