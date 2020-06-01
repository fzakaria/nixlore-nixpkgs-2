From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs has (SRI?) hashes that the Nix version in use on travis-ci (2.0.4) can't handle
Date: Mon, 01 Jun 2020 13:26:43 +0000
Message-ID: <89275.c636860221@nixpkgs.nixlore.dev>
In-Reply-To: <89275@nixpkgs.nixlore.dev>
References: <89275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89275#issuecomment-636860221
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Possibly also evaluate with the minver in CI.

Definitively, however in it's current form it's not really possible to use a different version depending on the target branch so changing it there would apply to everything.
