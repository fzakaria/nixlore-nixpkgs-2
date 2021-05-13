From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/dendrite: init
Date: Thu, 13 May 2021 17:26:59 +0000
Message-ID: <121777.c840711069@nixpkgs.nixlore.dev>
In-Reply-To: <121777@nixpkgs.nixlore.dev>
References: <121777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121777#issuecomment-840711069
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mjlbach I wasn't talking about hardening, sorry if it sounded like I was. I would just like to see a test using `tlsCert` and `tlsKey`, and I guess a fix for these options using systemd credentials. Hardening is a nice to have thing and can definitely be done in a separate PR.
