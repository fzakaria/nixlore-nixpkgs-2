From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.openai: 0.27.9 -> 0.28.0
Date: Fri, 01 Sep 2023 18:44:34 +0000
Message-ID: <252420.c1703185185@nixpkgs.nixlore.dev>
In-Reply-To: <252420@nixpkgs.nixlore.dev>
References: <252420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252420#issuecomment-1703185185
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 252420` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- chatgpt-retrieval-plugin.dist
- khoj
- khoj.dist

  2 packages failed to build:

- checkov
- checkov.dist

  14 packages built:

- chatblade
- chatblade.dist
- openai (python310Packages.openai)
- openai.dist (python310Packages.openai.dist)
- python310Packages.guidance
- python310Packages.guidance.dist
- python310Packages.minichain
- python310Packages.minichain.dist
- python311Packages.guidance
- python311Packages.guidance.dist
- python311Packages.openai
- python311Packages.openai.dist
- shell-genie
- shell-genie.dist
