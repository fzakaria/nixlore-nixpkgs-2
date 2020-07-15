From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 3.2.1 -> 3.6.1
Date: Wed, 15 Jul 2020 12:12:39 +0000
Message-ID: <93165.c658731625@nixpkgs.nixlore.dev>
In-Reply-To: <93165@nixpkgs.nixlore.dev>
References: <93165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93165#issuecomment-658731625
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this also broken in 20.03?

Partially broken, some functionality works (building images) but running images fails. Would be worth backporting this to 20.03.
