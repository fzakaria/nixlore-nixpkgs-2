From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix overriding with attrset when finalAttrs isn't used
Date: Wed, 05 Jul 2023 17:05:03 +0000
Message-ID: <241328.c1622157903@nixpkgs.nixlore.dev>
In-Reply-To: <241328@nixpkgs.nixlore.dev>
References: <241328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241328#issuecomment-1622157903
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

making overrideAttrs polymorphic adds to the cognitive overhead for no gain apart a few characters ?
