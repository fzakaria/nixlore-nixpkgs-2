From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpunit: enable for all platforms
Date: Tue, 18 Apr 2023 13:33:36 +0000
Message-ID: <226845.c1513169559@nixpkgs.nixlore.dev>
In-Reply-To: <226845@nixpkgs.nixlore.dev>
References: <226845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226845#issuecomment-1513169559
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While the diff looks good, I think the package does build on all platforms without this PR.

You are right. The flake-input in my project was too old and therefore haven't had phpunit in it. Sorry for the noise.
