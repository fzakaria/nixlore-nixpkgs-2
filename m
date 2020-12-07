From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.opam-file-format: 2.0.0 -> 2.1.2
Date: Mon, 07 Dec 2020 08:49:59 +0000
Message-ID: <106107.c739772106@nixpkgs.nixlore.dev>
In-Reply-To: <106107@nixpkgs.nixlore.dev>
References: <106107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106107#issuecomment-739772106
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased the commits to prevent the broken state you pointed out and also switched to `substituteInPlace` which is cleaner here, I agree.
