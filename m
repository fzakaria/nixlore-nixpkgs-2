From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nest-cli: 9.4.2 -> 10.1.17
Date: Mon, 11 Sep 2023 14:53:59 +0000
Message-ID: <254462.c1714053612@nixpkgs.nixlore.dev>
In-Reply-To: <254462@nixpkgs.nixlore.dev>
References: <254462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254462#issuecomment-1714053612
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah if this is the one I'm thinking of, just bug upstream and set `meta.broken = stdenv.isDarwin` for now here
