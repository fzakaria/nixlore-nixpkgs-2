From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.82.0 -> 7.83.0
Date: Fri, 29 Apr 2022 15:07:01 +0000
Message-ID: <170654.c1113428276@nixpkgs.nixlore.dev>
In-Reply-To: <170654@nixpkgs.nixlore.dev>
References: <170654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170654#issuecomment-1113428276
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All security updates for OpenSSL can be applied to Quictls:
quictls = openssl 3.0 + quic patch
