From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydrus: fix package name
Date: Sun, 16 Oct 2022 14:54:27 +0000
Message-ID: <196245.c1279985515@nixpkgs.nixlore.dev>
In-Reply-To: <196245@nixpkgs.nixlore.dev>
References: <196245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196245#issuecomment-1279985515
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `dateutil` is an alias, and those are disabled on Hydra so "primary" attribute names should be used.
