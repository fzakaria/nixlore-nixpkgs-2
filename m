From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell: Add hoogle option to developPackage
Date: Wed, 11 Nov 2020 02:32:20 +0000
Message-ID: <103061.c725089501@nixpkgs.nixlore.dev>
In-Reply-To: <103061@nixpkgs.nixlore.dev>
References: <103061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103061#issuecomment-725089501
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It'd also be nice to have a test for `developPackage` (similar to the test for `shellFor`), but that's more of a wish-list type thing. Not having a test shouldn't block this from being merged in.

Such a test would involve import-from-derivation, is that permissible in nixpkgs?
