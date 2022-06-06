From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change hashes to SRI format
Date: Mon, 06 Jun 2022 00:34:59 +0000
Message-ID: <176283.c1146920142@nixpkgs.nixlore.dev>
In-Reply-To: <176283@nixpkgs.nixlore.dev>
References: <176283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176283#issuecomment-1146920142
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> wondering: Would this cause a mass-rebuild?

Ideally not. Many of those packages are leaves.

The machine-generated can be problematic, however.
