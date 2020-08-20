From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.tsun: add typescript dependency
Date: Thu, 20 Aug 2020 18:53:03 +0000
Message-ID: <90326.c677838386@nixpkgs.nixlore.dev>
In-Reply-To: <90326@nixpkgs.nixlore.dev>
References: <90326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90326#issuecomment-677838386
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed a change for it to be `self.typescript` instead of `super.typescript`. See https://nixos.org/nixpkgs/manual/#sec-overlays-definition for `self` vs `super`
