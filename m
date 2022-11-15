From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A function `rebuildDependencyClosure` that produces an efficient closure for offline rebuilds
Date: Tue, 15 Nov 2022 22:13:02 +0000
Message-ID: <180529.c1315928696@nixpkgs.nixlore.dev>
In-Reply-To: <180529@nixpkgs.nixlore.dev>
References: <180529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180529#issuecomment-1315928696
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth and I talked about, but for the record 92 just needs review/rebase, and some things can be cleaned up based upon us exploring what `=` does in string contexts.
