From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma5: Noto Mono -> Noto Sans Mono
Date: Tue, 07 Jul 2020 16:12:55 +0000
Message-ID: <92593.c654969733@nixpkgs.nixlore.dev>
In-Reply-To: <92593@nixpkgs.nixlore.dev>
References: <92593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92593#issuecomment-654969733
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fontconfig uses a different font, it goes through available fonts alphabetically, on my machine it uses DejaVu instead of Noto. Should I open a backport pr for this?
