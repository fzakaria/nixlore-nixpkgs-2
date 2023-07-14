From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Fri, 14 Jul 2023 19:21:59 +0000
Message-ID: <177272.c1636309821@nixpkgs.nixlore.dev>
In-Reply-To: <177272@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#issuecomment-1636309821
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I've thrown all aspirations for good code over board to get something working, actually I like the approach taken towards nested attribute sets and the new `checkMetaAttr` interface. And at least it now gives somewhat decent error messages on all accounts.
