From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-du: 0.4.0 -> 0.4.1
Date: Wed, 03 Nov 2021 18:58:06 +0000
Message-ID: <144506.c959830672@nixpkgs.nixlore.dev>
In-Reply-To: <144506@nixpkgs.nixlore.dev>
References: <144506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144506#issuecomment-959830672
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @SuperSandro2000 @lovesegfault 

We can merge this, rebase #144197 and remove the `broken = stdenv.isDarwin` from `nix-du`.
