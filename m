From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars: update
Date: Fri, 03 Feb 2023 13:00:45 +0000
Message-ID: <214352.c1415839518@nixpkgs.nixlore.dev>
In-Reply-To: <214352@nixpkgs.nixlore.dev>
References: <214352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214352#issuecomment-1415839518
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The C++ grammar was broken again 

why was it broken again ? do you use an imperative version of nvim-treesitter rather than nixpkgs's version ? grammars can contain a testsuite (tree-sitter-cli test), whould this have prevented the issue ?
