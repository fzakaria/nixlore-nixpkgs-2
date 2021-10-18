From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: enable oomd by default
Date: Mon, 18 Oct 2021 21:57:05 +0000
Message-ID: <142149.c946199498@nixpkgs.nixlore.dev>
In-Reply-To: <142149@nixpkgs.nixlore.dev>
References: <142149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142149#issuecomment-946199498
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm this looked accidental, when I looked at blame on the derivation, the default of it being disabled was added in a random update pr with no specific comment.
