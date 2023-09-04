From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: extend check redirects
Date: Mon, 04 Sep 2023 18:48:27 +0000
Message-ID: <238846.c1705616760@nixpkgs.nixlore.dev>
In-Reply-To: <238846@nixpkgs.nixlore.dev>
References: <238846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238846#issuecomment-1705616760
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok. in that case i prefer the option, as that can be part of the machine config while in this case it's basically an impure input. edit: i got it wrong, this is set via an option aswell. i find it hacky, better have a proper option then.
