From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitea: 1.13.5 -> 1.13.6 + reformatting
Date: Tue, 23 Mar 2021 22:23:57 +0000
Message-ID: <117405.c805306817@nixpkgs.nixlore.dev>
In-Reply-To: <117405@nixpkgs.nixlore.dev>
References: <117405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117405#issuecomment-805306817
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

side question: Why is `nixosTests` passed as a function argument? It is never (explicitly) used anywhere.

**edit:** it is in fact used as described below, I just overlooked it. Thanks for the description.
