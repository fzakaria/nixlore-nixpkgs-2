From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc 1.55.0 intermittently crashes with SIGABRT while compiling the bitfield crate on macOs Monterey
Date: Sun, 07 Nov 2021 22:46:21 +0000
Message-ID: <144704.c962694902@nixpkgs.nixlore.dev>
In-Reply-To: <144704@nixpkgs.nixlore.dev>
References: <144704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144704#issuecomment-962694902
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also happens with `maplit` https://github.com/NixOS/nixpkgs/pull/144692#issuecomment-961752487 and `bitvec` https://github.com/NixOS/nixpkgs/pull/144685#issuecomment-962255708 on Monterey (12.0.1) for me.
