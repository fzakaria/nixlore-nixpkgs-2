From: "grindhold" <grindhold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgtkflow: split into 3 separate derivations
Date: Sat, 08 Oct 2022 19:19:50 +0000
Message-ID: <193697.c1272382256@nixpkgs.nixlore.dev>
In-Reply-To: <193697@nixpkgs.nixlore.dev>
References: <193697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193697#issuecomment-1272382256
X-GitHub-Login: grindhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've added the splits to -dev and -devdoc. i'd rather leave the demo app out. it's not really a demo at this point, merely a piece of code to get started and play around with that only makes sense when you have its sourcecode, too.  i even provide a nix-shell in the source-repo, so that anyone who wants to play on that level experiences minimal friction.
