From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] strictdoc: init at 0.0.26
Date: Sat, 16 Jul 2022 14:29:09 +0000
Message-ID: <163964.c1186199016@nixpkgs.nixlore.dev>
In-Reply-To: <163964@nixpkgs.nixlore.dev>
References: <163964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163964#issuecomment-1186199016
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

marked as broken for darwin-aarch64. pyopenssl, a python dependency, is broken for darwin-aarch64.

https://github.com/NixOS/nixpkgs/issues/175875

https://github.com/pyca/pyopenssl/issues/873
