From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Caddy: import Error during parsing: File to import not found
Date: Thu, 18 Feb 2021 13:41:33 +0000
Message-ID: <113534.c781351527@nixpkgs.nixlore.dev>
In-Reply-To: <113534@nixpkgs.nixlore.dev>
References: <113534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113534#issuecomment-781351527
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then you don't have to use such a workaround on NixOS and can just use it as described in it's documentation. There can be secrets in it, but i don't see how that's relevant here: https://caddyserver.com/docs/caddyfile/directives/basicauth
