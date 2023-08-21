From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unity3D "no usable version of libssl was found"
Date: Mon, 21 Aug 2023 02:25:34 +0000
Message-ID: <250448.c1685521471@nixpkgs.nixlore.dev>
In-Reply-To: <250448@nixpkgs.nixlore.dev>
References: <250448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250448#issuecomment-1685521471
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, are you sure that adding `openssl_1_1` doesn't work for 2021? I though I had tested it before and it did work. Did you make sure to restart unityhub and make sure that the one you're launching is the one with the added library?
