From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx(Mainline|Quic): 1.25.0
Date: Tue, 23 May 2023 16:53:59 +0000
Message-ID: <233646.c1559819956@nixpkgs.nixlore.dev>
In-Reply-To: <233646@nixpkgs.nixlore.dev>
References: <233646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233646#issuecomment-1559819956
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's still experimental: https://hg.nginx.org/nginx/rev/12dcf92b0c2c

How well is `quictls` maintained in nixpkgs? Apparently this should also work with openssl (see https://hg.nginx.org/nginx/rev/bddd3f76e3e5), but not sure which version we'd need for that. Maybe 3.2?
