From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.mkDerivation: default meta.mainProgram to pname
Date: Thu, 21 Oct 2021 19:47:09 +0000
Message-ID: <142474.c948949921@nixpkgs.nixlore.dev>
In-Reply-To: <142474@nixpkgs.nixlore.dev>
References: <142474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142474#issuecomment-948949921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Where is name=pname+version done? It could be that this is done in nixpkgs and nix does not know about it.
