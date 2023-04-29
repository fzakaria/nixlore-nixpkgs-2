From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.openai: 0.27.4 -> 0.27.5, python310Packages.openaiauth: 0.3.2 -> 0.3.6
Date: Sat, 29 Apr 2023 06:30:25 +0000
Message-ID: <228698.c1528687918@nixpkgs.nixlore.dev>
In-Reply-To: <228698@nixpkgs.nixlore.dev>
References: <228698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228698#issuecomment-1528687918
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 228698` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- checkov
- checkov.dist

  18 packages built:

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
- python310Packages.openaiauth
- python310Packages.openaiauth.dist
- python311Packages.openai
- python311Packages.openai.dist
- python311Packages.openaiauth
- python311Packages.openaiauth.dist
- shell-genie
- shell-genie.dist
