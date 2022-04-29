From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.82.0 -> 7.83.0
Date: Fri, 29 Apr 2022 12:59:41 +0000
Message-ID: <170654.c1113282990@nixpkgs.nixlore.dev>
In-Reply-To: <170654@nixpkgs.nixlore.dev>
References: <170654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170654#issuecomment-1113282990
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it still requires the patched openssl I am not sure if we should.

Patch is based on this PR - https://github.com/openssl/openssl/pull/8797
There will be no official support for a long time - https://daniel.haxx.se/blog/2021/10/25/the-quic-api-openssl-will-not-provide/
