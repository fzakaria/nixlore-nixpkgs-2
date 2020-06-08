From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Disable jit support for rubyMinimal - to reduce closure size significantly
Date: Mon, 08 Jun 2020 07:15:41 +0000
Message-ID: <89445.c640414717@nixpkgs.nixlore.dev>
In-Reply-To: <89445@nixpkgs.nixlore.dev>
References: <89445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89445#issuecomment-640414717
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It still has support for gems, so some will fail with gcc. What exactly is the use case for `rubyMinimal`?
