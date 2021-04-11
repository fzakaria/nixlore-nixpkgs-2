From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] rustup: 1.22.1 -> 1.23.1
Date: Sun, 11 Apr 2021 14:40:02 +0000
Message-ID: <118897.c817318637@nixpkgs.nixlore.dev>
In-Reply-To: <118897@nixpkgs.nixlore.dev>
References: <118897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118897#issuecomment-817318637
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Particularly weird because rustup 1.22.1 _also_ uses `sys-info` 0.6.1, but builds it successfully.

`RUST_BACKTRACE=1` is no help.
