From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: llama-cpp-python
Date: Sun, 10 Sep 2023 18:17:12 +0000
Message-ID: <242792.c1712903621@nixpkgs.nixlore.dev>
In-Reply-To: <242792@nixpkgs.nixlore.dev>
References: <242792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242792#issuecomment-1712903621
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I doubt llama-cpp-python will be interested in maintaining its own flake?
But we can just put the flake anywhere of course :slightly_smiling_face: 
https://gist.github.com/mausch/f525326eb70528f04b626fb9e01fcb58
Just need https://github.com/NixOS/nixpkgs/pull/244564 to build the OpenAI-compatible server.
