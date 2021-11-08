From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/57] haskellPackages: update stackage and hackage
Date: Mon, 08 Nov 2021 22:44:42 +0000
Message-ID: <144707.c963642401@nixpkgs.nixlore.dev>
In-Reply-To: <144707@nixpkgs.nixlore.dev>
References: <144707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144707#issuecomment-963642401
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`futhark` now (really) requires aeson 2.0.0.0, may need to restrict its version for now.

Edit: done in e6272c1.
