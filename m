From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl_1_1: fix build on Darwin
Date: Sat, 15 Jan 2022 12:31:31 +0000
Message-ID: <155079.r853544076@nixpkgs.nixlore.dev>
In-Reply-To: <155079@nixpkgs.nixlore.dev>
References: <155079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155079#pullrequestreview-853544076
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for noticing this. `with lib` considered evil indeed. :fire:

Reviewed-by: mweinelt <mweinelt@users.noreply.github.com>
