From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: Support Mini Panel
Date: Fri, 15 Apr 2022 17:19:08 +0000
Message-ID: <168789.c1100240914@nixpkgs.nixlore.dev>
In-Reply-To: <168789@nixpkgs.nixlore.dev>
References: <168789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168789#issuecomment-1100240914
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... This might actually be a suboptimal approach. I'm depending on nixpkgs libraries instead of some bundled with Resolve. Maybe that is the wrong idea.

I am having trouble replicating this to Resolve Studio. I'll see if using the bundled libraries helps with that and if so then consider updating this PR.
