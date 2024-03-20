From: "ldub" <ldub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] writeTextFile: support `preInstall`, `postInstall`, `doInstallCheck`, and `installCheckPhase` attributes via `derivationArgs`
Date: Wed, 20 Mar 2024 18:05:22 +0000
Message-ID: <243023.c2010280879@nixpkgs.nixlore.dev>
In-Reply-To: <243023@nixpkgs.nixlore.dev>
References: <243023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243023#issuecomment-2010280879
X-GitHub-Login: ldub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank added the stale label to #223144 yesterday. That PR depends on this writeTextFile change to be able to ship it. @ShamrockLee is it clear what we need to do to ship this writeTextFile change? Is it possible to ship it?
