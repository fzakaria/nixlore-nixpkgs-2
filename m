From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: enable tests
Date: Thu, 12 May 2022 21:09:19 +0000
Message-ID: <170828.c1125425491@nixpkgs.nixlore.dev>
In-Reply-To: <170828@nixpkgs.nixlore.dev>
References: <170828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170828#issuecomment-1125425491
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re: the speed, the most fruitful thing could be finding the tests which take some time to do precisely nothing because they fail to find a tool they need and figuring out why.
