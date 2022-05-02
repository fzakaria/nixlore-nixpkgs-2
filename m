From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.preprocess-cancellation: fix build
Date: Mon, 02 May 2022 06:36:16 +0000
Message-ID: <171200.r958751365@nixpkgs.nixlore.dev>
In-Reply-To: <171200@nixpkgs.nixlore.dev>
References: <171200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171200#pullrequestreview-958751365
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

~~Just tested, and this PR produces an empty package that's not usable. After you fix it, we should probably have a `pythonImportsCheck`.~~

Nevermind, I had some other stray changes. Please ignore this.
