From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.matplotx: init at 0.3.10
Date: Thu, 20 Apr 2023 10:30:49 +0000
Message-ID: <227075.c1516094541@nixpkgs.nixlore.dev>
In-Reply-To: <227075@nixpkgs.nixlore.dev>
References: <227075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227075#issuecomment-1516094541
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that `setuptools` is missing from `nativeBuildInputs`.
Also, `pytestCheckHook` too.
