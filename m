From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/dendrite: init
Date: Wed, 05 May 2021 08:52:29 +0000
Message-ID: <121777.c832525971@nixpkgs.nixlore.dev>
In-Reply-To: <121777@nixpkgs.nixlore.dev>
References: <121777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121777#issuecomment-832525971
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In light of https://github.com/NixOS/nixpkgs/pull/121728#issuecomment-832513024, can we please add TLS to the test with a non world-readable key? That should fail atm.
