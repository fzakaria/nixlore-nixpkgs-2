From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.chispa: disable tests and adjust inputs
Date: Fri, 28 Oct 2022 13:27:27 +0000
Message-ID: <198273.c1295000469@nixpkgs.nixlore.dev>
In-Reply-To: <198273@nixpkgs.nixlore.dev>
References: <198273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198273#issuecomment-1295000469
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 198273` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python310Packages.gradient
- python310Packages.gradient-utils
- python39Packages.gradient
- python39Packages.gradient-utils

  8 packages built:

- python310Packages.chispa
- python310Packages.hyperopt
- python310Packages.pyspark
- python310Packages.shap
- python39Packages.chispa
- python39Packages.hyperopt
- python39Packages.pyspark
- python39Packages.shap
