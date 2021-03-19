From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-language-server: Fix build
Date: Fri, 19 Mar 2021 16:18:19 +0000
Message-ID: <116841.c802950287@nixpkgs.nixlore.dev>
In-Reply-To: <116841@nixpkgs.nixlore.dev>
References: <116841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116841#issuecomment-802950287
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the pipeline breakage is not from this PR but from some earlier. Still it is not great that we cannot rely on ofborg to check if everything evals. It would be nice if someone could look into this.
