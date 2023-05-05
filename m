From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai: 0.27.5 -> 0.27.6v2
Date: Fri, 05 May 2023 18:07:57 +0000
Message-ID: <230103.c1536602457@nixpkgs.nixlore.dev>
In-Reply-To: <230103@nixpkgs.nixlore.dev>
References: <230103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230103#issuecomment-1536602457
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 230103` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- checkov
- checkov.dist

  16 packages built:

- chatblade
- chatblade.dist
- chatgpt-retrieval-plugin
- chatgpt-retrieval-plugin.dist
- khoj
- khoj.dist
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
