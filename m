From: "berberman" <berberman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.nvfetcher: add to top-level
Date: Fri, 28 May 2021 08:20:37 +0000
Message-ID: <124719.c850242761@nixpkgs.nixlore.dev>
In-Reply-To: <124719@nixpkgs.nixlore.dev>
References: <124719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124719#issuecomment-850242761
X-GitHub-Login: berberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for noting that, the upcoming version requires `generateOptparseApplicativeCompletion`, and I'll add this new one and move them to configuration-common.nix at once.
