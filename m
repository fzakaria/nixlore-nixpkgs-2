From: "nbren12" <nbren12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python37Packages.tensorflow-bin_2: fix tensorflow-bin_2 on mac
Date: Mon, 12 Apr 2021 01:59:33 +0000
Message-ID: <116496.c817428416@nixpkgs.nixlore.dev>
In-Reply-To: <116496@nixpkgs.nixlore.dev>
References: <116496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116496#issuecomment-817428416
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. @SuperSandro2000. I was just confused bc you "approved" the PR and then asked a question w/o saying it was a requirement for merging.  I didn't know what you wanted me to do nor why. I would've appreciated some reasoning for this since `_darwinAllowLocalNetworking` is not used in all python packages, is not documented online, and starts with a "_" which coming from python typically implies it is a private API to be avoided.
