From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The `libc.so` file of `glibc` is not a shared object.
Date: Sat, 09 Sep 2023 13:41:14 +0000
Message-ID: <253889.c1712514751@nixpkgs.nixlore.dev>
In-Reply-To: <253889@nixpkgs.nixlore.dev>
References: <253889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253889#issuecomment-1712514751
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using `x86_64-unknown-linux-musl` it shouldn't be using any glibc anyways, correct?
