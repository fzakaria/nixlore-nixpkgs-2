From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gopass fails to build on current master
Date: Fri, 22 Jul 2022 09:00:47 +0000
Message-ID: <182440.c1192347578@nixpkgs.nixlore.dev>
In-Reply-To: <182440@nixpkgs.nixlore.dev>
References: <182440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182440#issuecomment-1192347578
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bug in Go 1.18.4, see https://github.com/gopasspw/gopass/issues/2280, https://github.com/NixOS/nixpkgs/pull/182327
