From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: musl: Trivial binaries built with musl will fault on nixos
Date: Thu, 30 Jul 2020 12:51:53 +0000
Message-ID: <94228.c666345210@nixpkgs.nixlore.dev>
In-Reply-To: <94228@nixpkgs.nixlore.dev>
References: <94228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94228#issuecomment-666345210
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per #musl channel on IRC running binaries using the musl libc with the glibc interpreter is not supported.
