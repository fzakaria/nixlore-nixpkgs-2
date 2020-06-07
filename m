From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dune_2: 2.5.1 -> 2.6.0
Date: Sun, 07 Jun 2020 21:42:27 +0000
Message-ID: <89651.c640284208@nixpkgs.nixlore.dev>
In-Reply-To: <89651@nixpkgs.nixlore.dev>
References: <89651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89651#issuecomment-640284208
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's an upstream issue, configurator should compile with 4.07 https://github.com/ocaml/dune/pull/3532. 
I'll add `minimumOCamlVersion` if there is no news from upstream
