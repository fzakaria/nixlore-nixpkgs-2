From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rubyMinimal: don't reference stdenv.cc
Date: Thu, 11 Jun 2020 16:52:28 +0000
Message-ID: <89726.c642806006@nixpkgs.nixlore.dev>
In-Reply-To: <89726@nixpkgs.nixlore.dev>
References: <89726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89726#issuecomment-642806006
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait @matthewbauer , I didn't mean to show this PR as ready to merge, I'm afraid you've missed my previous comment. Also, it seemed as if the Darwin tests have failed. Could you please give an opinion on [the idea I had](https://github.com/NixOS/nixpkgs/pull/89726#issuecomment-640226713)? I think we'll need a revert PR or simply a different one that will implement that idea.
