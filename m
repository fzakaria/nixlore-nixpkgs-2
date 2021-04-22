From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd: Generalize builder to any-bsd setup hook
Date: Thu, 22 Apr 2021 09:53:35 +0000
Message-ID: <119916.c824703162@nixpkgs.nixlore.dev>
In-Reply-To: <119916@nixpkgs.nixlore.dev>
References: <119916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119916#issuecomment-824703162
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I'm realising I don't understand how the builder works.  Does bmake look at environment variables by default or something?  How do all these things we export become Make variables?
