From: "meain" <meain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect timezone reported in logseq
Date: Mon, 20 Feb 2023 15:50:46 +0000
Message-ID: <217320.c1437227358@nixpkgs.nixlore.dev>
In-Reply-To: <217320@nixpkgs.nixlore.dev>
References: <217320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217320#issuecomment-1437227358
X-GitHub-Login: meain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only test I can think of is to run `date` from within the same environment as the one logseq is being run.

I'm not sure if this is what you mean by same environment, but running `date` from the same shell as the one I was running the built `./result/bin/logseq` reports correct date.
