From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: disable module signing
Date: Mon, 28 Dec 2020 20:24:36 +0000
Message-ID: <107625.r559291227@nixpkgs.nixlore.dev>
In-Reply-To: <107625@nixpkgs.nixlore.dev>
References: <107625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107625#pullrequestreview-559291227
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'd love to see some people tinkering with this feature for their own locked down systems (building their own kernels with their own keys), but it probably doesn't make much sense to default to a nonreproducible key in nixpkgs. :+1:

Reviewed-by: flokli <flokli@users.noreply.github.com>
