From: "rgrunbla" <rgrunbla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ns-3: 3.35 -> 3.37
Date: Wed, 14 Dec 2022 14:43:52 +0000
Message-ID: <206087.c1351545364@nixpkgs.nixlore.dev>
In-Reply-To: <206087@nixpkgs.nixlore.dev>
References: <206087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206087#issuecomment-1351545364
X-GitHub-Login: rgrunbla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this is a work in progress for packaging ns-3 3.37, which changed of build system from waf to a cmake based one, but with an helper python script for the cmake configuration. I will probably need some help regarding this packaging.
