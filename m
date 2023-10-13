From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.meson-python: run hook in postConfigure
Date: Fri, 13 Oct 2023 13:54:51 +0000
Message-ID: <260637.c1761563286@nixpkgs.nixlore.dev>
In-Reply-To: <260637@nixpkgs.nixlore.dev>
References: <260637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260637#issuecomment-1761563286
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should be pretty safe — only a handful of packages actually use this hook, and I've built them all successfully.
