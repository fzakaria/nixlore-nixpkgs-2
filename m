From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/maven: prefer maven.buildMavenPackage over mvn2nix
Date: Tue, 02 Jan 2024 23:18:06 +0000
Message-ID: <240553.c1874676306@nixpkgs.nixlore.dev>
In-Reply-To: <240553@nixpkgs.nixlore.dev>
References: <240553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240553#issuecomment-1874676306
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The documentation didn't reflect the actual status in nixpkgs, where all packages depending on Maven use `maven.buildMavenPackage` or the double invocation.
