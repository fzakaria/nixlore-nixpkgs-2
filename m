From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: fix allow_reboot
Date: Wed, 15 Mar 2023 23:32:38 +0000
Message-ID: <221251.c1470979443@nixpkgs.nixlore.dev>
In-Reply-To: <221251@nixpkgs.nixlore.dev>
References: <221251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221251#issuecomment-1470979443
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tfc Thank you for the suggestion.

I have added a `Machine.reboot()` implementation, and updated the example in this PR.
