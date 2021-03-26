From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koka: init at 2.1.1
Date: Fri, 26 Mar 2021 18:30:44 +0000
Message-ID: <117447.c808432130@nixpkgs.nixlore.dev>
In-Reply-To: <117447@nixpkgs.nixlore.dev>
References: <117447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117447#issuecomment-808432130
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and after almost an hour it build.

Can you try starting it and typing something like `1 + 1` and pressing enter? That should invoke the C compiler and produce a result (yes koka is at that stage where the REPL generates C, compiles and executes it…).
