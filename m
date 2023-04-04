From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.openai: 0.27.2 -> 0.27.4
Date: Tue, 04 Apr 2023 17:25:26 +0000
Message-ID: <224681.c1496339437@nixpkgs.nixlore.dev>
In-Reply-To: <224681@nixpkgs.nixlore.dev>
References: <224681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224681#issuecomment-1496339437
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 224681` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- chatgpt-retrieval-plugin
- chatgpt-retrieval-plugin.dist

  10 packages built:

- khoj
- khoj.dist
- openai (python310Packages.openai)
- openai-full
- openai-full.dist
- openai.dist (python310Packages.openai.dist)
- python311Packages.openai
- python311Packages.openai.dist
- shell-genie
- shell-genie.dist
