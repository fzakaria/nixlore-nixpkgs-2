From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Test whether all agda packages build on CI
Date: Tue, 26 Jan 2021 11:56:13 +0000
Message-ID: <98209.c767495217@nixpkgs.nixlore.dev>
In-Reply-To: <98209@nixpkgs.nixlore.dev>
References: <98209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98209#issuecomment-767495217
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Think it would go here https://github.com/NixOS/nixpkgs/blob/13a6565c4c5fd34c4dcaf3fc06471a49e100b8ab/pkgs/build-support/agda/default.nix#L75 so that it is put in any package made with `agdaPackages.mkDerivation`
