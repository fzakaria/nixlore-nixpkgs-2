From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.buildNpmPackage fails to build registry correctly
Date: Thu, 12 Oct 2023 18:06:56 +0000
Message-ID: <225586.c1760118541@nixpkgs.nixlore.dev>
In-Reply-To: <225586@nixpkgs.nixlore.dev>
References: <225586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225586#issuecomment-1760118541
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be fixed with the change from `ureq` to `isahc`. Feel free to reopen if you continue to have issues

Thanks for the report!
