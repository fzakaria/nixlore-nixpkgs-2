From: "keldu" <keldu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configuring for a hip dependency produces CMake Error in hip-config.cmake during build
Date: Thu, 16 Feb 2023 15:27:00 +0000
Message-ID: <216655.c1433264600@nixpkgs.nixlore.dev>
In-Reply-To: <216655@nixpkgs.nixlore.dev>
References: <216655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216655#issuecomment-1433264600
X-GitHub-Login: keldu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My aim is to make a PR with ginkgo(-hpc) itself, but I'd prefer to have hip available as a backend as well.
The [1] patch file will be removed for ginkgo 1.6.0 since I already merged a PR fixing our cmake files, but I guess this is irrelevant in this context.
