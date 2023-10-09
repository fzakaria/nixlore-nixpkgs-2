From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tree-sitter.builtGrammars.tree-sitter-typst
Date: Mon, 09 Oct 2023 09:02:32 +0000
Message-ID: <259946.c1752601691@nixpkgs.nixlore.dev>
In-Reply-To: <259946@nixpkgs.nixlore.dev>
References: <259946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259946#issuecomment-1752601691
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for the inconvenience that I have caused everyone. 

I noticed that I had made the mistake of assuming that the parser binary would compile without any issues due to working on two things at once. Because of this I wrote a PR yesterday to solve this exact issue and the good news is that the PR was recently merged, #259779.

I suggest you try the new PR out and report back if it worked as intended or not! :)
