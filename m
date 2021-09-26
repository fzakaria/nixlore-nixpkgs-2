From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hledger-check-fancyassertions: init at 1.23
Date: Sun, 26 Sep 2021 13:27:09 +0000
Message-ID: <139534.c927306806@nixpkgs.nixlore.dev>
In-Reply-To: <139534@nixpkgs.nixlore.dev>
References: <139534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139534#issuecomment-927306806
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seems the build is failing because hledger's version in nixpkgs `master` is older than my local override. It seems hackage packages are not updated regularly anymore.
