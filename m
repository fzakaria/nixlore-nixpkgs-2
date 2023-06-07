From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.openai: 0.27.7 -> 0.27.8
Date: Wed, 07 Jun 2023 02:09:33 +0000
Message-ID: <236383.c1579759241@nixpkgs.nixlore.dev>
In-Reply-To: <236383@nixpkgs.nixlore.dev>
References: <236383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236383#issuecomment-1579759241
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 236383` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- khoj
- khoj.dist

  2 packages failed to build:

- checkov
- checkov.dist

  15 packages built:

- chatblade
- chatblade.dist
- chatgpt-retrieval-plugin
- chatgpt-retrieval-plugin.dist
- imaginer
- openai (python310Packages.openai)
- openai-full
- openai-full.dist
- openai.dist (python310Packages.openai.dist)
- python310Packages.langchain
- python310Packages.langchain.dist
- python311Packages.openai
- python311Packages.openai.dist
- shell-genie
- shell-genie.dist
