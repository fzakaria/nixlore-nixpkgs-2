From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages: ensure all derivations provide python modules
Date: Fri, 28 Oct 2022 14:40:39 +0000
Message-ID: <194205.c1295084384@nixpkgs.nixlore.dev>
In-Reply-To: <194205@nixpkgs.nixlore.dev>
References: <194205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194205#issuecomment-1295084384
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have broken `neovim-remote` on the `stdenv` call in `doCheck`.
