From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dendrite: rename http(s)Port to http(s)Address
Date: Mon, 14 Mar 2022 17:26:33 +0000
Message-ID: <163772.c1067092789@nixpkgs.nixlore.dev>
In-Reply-To: <163772@nixpkgs.nixlore.dev>
References: <163772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163772#issuecomment-1067092789
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mkRemovedOptionModule` maybe is better, since users need to change the value.
