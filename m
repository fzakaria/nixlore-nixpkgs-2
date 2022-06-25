From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] remove some packages marked broken for over 1.5 years
Date: Sat, 25 Jun 2022 13:45:44 +0000
Message-ID: <175961.c1166290439@nixpkgs.nixlore.dev>
In-Reply-To: <175961@nixpkgs.nixlore.dev>
References: <175961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175961#issuecomment-1166290439
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/179011 shows that this PR removed `default.nix` but left `*.patch` files behind for `syncthing-gtk`.

There might be more left-overs from this incomplete PR.
