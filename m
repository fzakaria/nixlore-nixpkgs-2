From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coordgenlibs: 1.4.2 -> 2.0.0
Date: Sat, 27 Mar 2021 17:38:47 +0000
Message-ID: <117765.r622688774@nixpkgs.nixlore.dev>
In-Reply-To: <117765@nixpkgs.nixlore.dev>
References: <117765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117765#pullrequestreview-622688774
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I built it + python38Packages.rdkit locally on x86_64-linux and tested generating some 2D structures in rdkit, which uses this library. Despite the major version bump, everything looks great.

Release notes are very minor: https://github.com/schrodinger/coordgenlibs/releases/tag/v2.0.0

Reviewed-by: rmcgibbo <rmcgibbo@users.noreply.github.com>
