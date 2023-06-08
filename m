From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.langchain: 0.0.188 -> 0.0.193; python3Packages.langchainplus-sdk: init at 0.0.6
Date: Thu, 08 Jun 2023 00:35:22 +0000
Message-ID: <236479.c1581702222@nixpkgs.nixlore.dev>
In-Reply-To: <236479@nixpkgs.nixlore.dev>
References: <236479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236479#issuecomment-1581702222
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python310Packages.langchain python310Packages.langchain.passthru.tests python310Packages.langchainplus-sdk python310Packages.langchainplus-sdk.passthru.tests
