From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/networkd: reimplement useDHCP in a sensible way
Date: Wed, 03 Jan 2024 10:47:52 +0000
Message-ID: <167327.c1875171626@nixpkgs.nixlore.dev>
In-Reply-To: <167327@nixpkgs.nixlore.dev>
References: <167327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167327#issuecomment-1875171626
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> with the caveat that the wait-for-online service will not succeed

What service is this referring to? Is it `systemd-networkd-wait-online.service`?
