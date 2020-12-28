From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] consul: rewrite nixos module
Date: Mon, 28 Dec 2020 14:38:55 +0000
Message-ID: <107798.c751733445@nixpkgs.nixlore.dev>
In-Reply-To: <107798@nixpkgs.nixlore.dev>
References: <107798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107798#issuecomment-751733445
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we can utilize this unit via `systemd.packages` and automatically stay (mostly) in sync with the upstream unit.

Is it explains somewhere how that works, e.g. will it still be overridable in NixOS?
