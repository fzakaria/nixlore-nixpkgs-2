From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Hare programming language: init
Date: Sat, 30 Apr 2022 12:55:01 +0000
Message-ID: <170359.c1113984316@nixpkgs.nixlore.dev>
In-Reply-To: <170359@nixpkgs.nixlore.dev>
References: <170359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170359#issuecomment-1113984316
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do dependencies need to be specified in both buildInputs and nativeBuildInputs? 

`strictDeps = true;` forces this sometimes.
