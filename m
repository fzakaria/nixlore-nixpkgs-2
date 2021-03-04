From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bee: make it able to start n instances
Date: Thu, 04 Mar 2021 11:49:49 +0000
Message-ID: <113940.c790557498@nixpkgs.nixlore.dev>
In-Reply-To: <113940@nixpkgs.nixlore.dev>
References: <113940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113940#issuecomment-790557498
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if you're concerned about the maintenance, then you can just remove it any time if, for whatever reason, it starts to bitrot.

That isn't how you run a successful OS. Users start depending on software, then developers remove it... bad situation. Every time we accept something into nixpkgs it comes with certain technical debt. This is one reason NUR exists.
