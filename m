From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.scikit-fuzzy: unbreak by disabling erroring test
Date: Sun, 14 May 2023 18:50:09 +0000
Message-ID: <231889.c1546974653@nixpkgs.nixlore.dev>
In-Reply-To: <231889@nixpkgs.nixlore.dev>
References: <231889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231889#issuecomment-1546974653
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 231889` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- intensity-normalization (python310Packages.intensity-normalization)
- intensity-normalization.dist (python310Packages.intensity-normalization.dist)
- python311Packages.intensity-normalization
- python311Packages.intensity-normalization.dist

  4 packages built:

- python310Packages.scikit-fuzzy
- python310Packages.scikit-fuzzy.dist
- python311Packages.scikit-fuzzy
- python311Packages.scikit-fuzzy.dist
