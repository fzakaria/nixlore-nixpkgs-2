From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/make-options-doc: replace xslt with python where possible, remove olinkdb
Date: Fri, 03 Feb 2023 13:05:50 +0000
Message-ID: <212289.c1415845605@nixpkgs.nixlore.dev>
In-Reply-To: <212289@nixpkgs.nixlore.dev>
References: <212289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212289#issuecomment-1415845605
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pennae, awesome! What's the plan for the markdown renderer? Are we writing our own or should we try integrating [MDRenderer from mdformat](https://github.com/executablebooks/mdformat/blob/0cbd2054dedf98ec8366001c8a16eacfa85cebc1/src/mdformat/renderer/__init__.py#L27)?
