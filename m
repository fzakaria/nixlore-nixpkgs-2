From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rr: disable LTO and build with current stdenv
Date: Sun, 24 Apr 2022 17:05:39 +0000
Message-ID: <170072.c1107879958@nixpkgs.nixlore.dev>
In-Reply-To: <170072@nixpkgs.nixlore.dev>
References: <170072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170072#issuecomment-1107879958
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am, but I don't know if I'll have enough time in the near future to investigate. Since other distributions don't hit this, the most likely explanation is that this is a bug with some Nix gcc/binutils wrapper.
