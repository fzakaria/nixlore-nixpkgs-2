From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorch-bin: init at 1.6.0
Date: Mon, 31 Aug 2020 14:34:28 +0000
Message-ID: <96488.c683817828@nixpkgs.nixlore.dev>
In-Reply-To: <96488@nixpkgs.nixlore.dev>
References: <96488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96488#issuecomment-683817828
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since the same libraries are distributed through PyPi, I would assume
> that redistribution is fine. But I can ask upstream if necessary.

Changed the license to `unfree` for now, builds are so fast anyway that having this in the binary cache is not really needed.
