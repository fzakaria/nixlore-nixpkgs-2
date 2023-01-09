From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] litemdview: init at 0.0.32
Date: Mon, 09 Jan 2023 07:23:22 +0000
Message-ID: <209770.c1375201068@nixpkgs.nixlore.dev>
In-Reply-To: <209770@nixpkgs.nixlore.dev>
References: <209770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209770#issuecomment-1375201068
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, and just realising, if it is inspired by suckless, is it also "configure through patches"?

In this case an overridable `patches ? []` would make sense.
