From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-media-sdk: 20.4.1 -> 20.5.1
Date: Sat, 03 Apr 2021 19:23:14 +0000
Message-ID: <116190.c812913938@nixpkgs.nixlore.dev>
In-Reply-To: <116190@nixpkgs.nixlore.dev>
References: <116190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116190#issuecomment-812913938
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just built `soundkonverter` successfully from this PR after removing `aacgain` as a dependency.
So if you want to merge this before @robbinch or I had the chance to fix aacgain, then I'd be okay with that and remove it as a dependency – at least for a while.
