From: "dottedmag" <dottedmag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcrypt.so.1: support newer hash types via libxcrypt
Date: Thu, 10 Jun 2021 06:19:30 +0000
Message-ID: <112371.c858342230@nixpkgs.nixlore.dev>
In-Reply-To: <112371@nixpkgs.nixlore.dev>
References: <112371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112371#issuecomment-858342230
X-GitHub-Login: dottedmag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libxcrypt` is already packaged in nixpkgs, so I don't see why it wouldn't be possible. See the linked `linux-pam` package change as a guide.
