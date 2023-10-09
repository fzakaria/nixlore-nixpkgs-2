From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] rocm-related: 5.4.X -> 5.7.0
Date: Mon, 09 Oct 2023 10:12:22 +0000
Message-ID: <258328.r1664039555@nixpkgs.nixlore.dev>
In-Reply-To: <258328@nixpkgs.nixlore.dev>
References: <258328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258328#pullrequestreview-1664039555
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Impressive!
Thanks a lot for all the updates.

I tested OpenCL and it works fine (`$(nix-build -A rocmPackages.clr.impureTests)`).

Reviewed-by: Flakebi <Flakebi@users.noreply.github.com>
