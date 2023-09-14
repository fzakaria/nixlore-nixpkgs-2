From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 1.7.6 -> 2.0.0
Date: Thu, 14 Sep 2023 14:48:10 +0000
Message-ID: <255061.c1719604062@nixpkgs.nixlore.dev>
In-Reply-To: <255061@nixpkgs.nixlore.dev>
References: <255061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255061#issuecomment-1719604062
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@evax, @natsukium - I would like to update xgboost to 2.0.0, but python-module/shap breaks. I am not sure if it was broken already or simply not ready for xgboost 2.0.0. Please see the log above where a unit test appears to fail. Let me know if you have any objections, otherwise I am going to open this PR for review and merge. Thanks!
