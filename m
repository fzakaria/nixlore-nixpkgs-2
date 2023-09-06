From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xandikos: 0.2.8 -> 0.2.10
Date: Wed, 06 Sep 2023 10:00:46 +0000
Message-ID: <253523.c1708041548@nixpkgs.nixlore.dev>
In-Reply-To: <253523@nixpkgs.nixlore.dev>
References: <253523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253523#issuecomment-1708041548
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was a little more complicated. `dulwich` had to be updated as well and [a bug in xandikos' socket activation](https://github.com/jelmer/xandikos/issues/260) must be patched.
