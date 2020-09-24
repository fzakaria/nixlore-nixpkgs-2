From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] thunderbird, thunderbird-bin: 78.2.2 -> 78.3.0 [High security fix]
Date: Thu, 24 Sep 2020 09:31:13 +0000
Message-ID: <98628.c698231190@nixpkgs.nixlore.dev>
In-Reply-To: <98628@nixpkgs.nixlore.dev>
References: <98628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98628#issuecomment-698231190
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to [this blog post](https://blog.thunderbird.net/2020/09/openpgp-in-thunderbird-78/) this is the version that users still on Thunderbird 68 should update to. OpenPGP support is enabled by default and Thunderbird 68 will no longer receive security fixes after September 2020. If I read https://github.com/NixOS/nixpkgs/pull/93227 correctly the 68 package should be dropped now?
