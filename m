From: "jyooru" <jyooru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/coding-conventions: Fix version attribute suffix to match reality
Date: Wed, 02 Mar 2022 05:10:08 +0000
Message-ID: <156857.c1056239035@nixpkgs.nixlore.dev>
In-Reply-To: <156857@nixpkgs.nixlore.dev>
References: <156857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156857#issuecomment-1056239035
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the best way to fix packages that use the wrong suffixes?

For example, all packages in the `minecraftServers` attribute (which I maintain) are now wrong. Do I need to add some aliases for backwards compatibility?
