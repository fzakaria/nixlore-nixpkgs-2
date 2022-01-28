From: "leojrfs" <leojrfs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreutils 8.31 tests don't pass on AArch64 musl build
Date: Fri, 28 Jan 2022 16:30:50 +0000
Message-ID: <97351.c1024384371@nixpkgs.nixlore.dev>
In-Reply-To: <97351@nixpkgs.nixlore.dev>
References: <97351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97351#issuecomment-1024384371
X-GitHub-Login: leojrfs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

still happens for `coreutils` 9.0 when building using pkgsMusl.
x86_64 builds succeed, but aarch64 builds fails.
