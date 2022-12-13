From: "heijligen" <heijligen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cvc4: Use cmakeFlags
Date: Tue, 13 Dec 2022 17:00:32 +0000
Message-ID: <205367.c1349068687@nixpkgs.nixlore.dev>
In-Reply-To: <205367@nixpkgs.nixlore.dev>
References: <205367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205367#issuecomment-1349068687
X-GitHub-Login: heijligen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've moved `symfpu` to `propagatedBuildInputs`.

Maybe we should then do the same for `cvc5`
