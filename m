From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treesitter grammars: look for scanner.c
Date: Mon, 08 Feb 2021 20:58:38 +0000
Message-ID: <108639.c775457111@nixpkgs.nixlore.dev>
In-Reply-To: <108639@nixpkgs.nixlore.dev>
References: <108639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108639#issuecomment-775457111
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cole-h @SuperSandro2000 can we get this merged? The javascript parser is broken too, and probably other parsers are also broken
I tested it locally and fixes the js and rust parsers
closes #111526
