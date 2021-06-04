From: "iimog" <iimog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rhdf5: fix build (#125101)
Date: Fri, 04 Jun 2021 11:40:02 +0000
Message-ID: <125556.c854639451@nixpkgs.nixlore.dev>
In-Reply-To: <125556@nixpkgs.nixlore.dev>
References: <125556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125556#issuecomment-854639451
X-GitHub-Login: iimog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build is fixed by these changes. I'm also able to do `library(rhdf5)` in `R` with no errors when built from this.
