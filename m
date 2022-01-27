From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: only use cryptsetup units if systemd was built with it
Date: Thu, 27 Jan 2022 20:55:10 +0000
Message-ID: <157053.c1023630531@nixpkgs.nixlore.dev>
In-Reply-To: <157053@nixpkgs.nixlore.dev>
References: <157053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157053#issuecomment-1023630531
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The condition is kind of ugly, but I'm not sure if there's a much better way to do it? Suggestions welcome.

@ofborg test installer
