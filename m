From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: disallow relative paths
Date: Wed, 02 Nov 2022 09:37:01 +0000
Message-ID: <199077.c1299942705@nixpkgs.nixlore.dev>
In-Reply-To: <199077@nixpkgs.nixlore.dev>
References: <199077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199077#issuecomment-1299942705
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we could use `name` if `name` contains a `/`, and `~/${name}` otherwise?

Sounds good to me. Please do this.
