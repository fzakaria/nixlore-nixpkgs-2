From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "cln: fix build on darwin"
Date: Tue, 31 May 2022 22:43:09 +0000
Message-ID: <175027.c1142706700@nixpkgs.nixlore.dev>
In-Reply-To: <175027@nixpkgs.nixlore.dev>
References: <175027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175027#issuecomment-1142706700
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right. I can confirm. Ok then the dependency should be removed since cvc4 still works without cln.
