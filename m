From: "teor2345" <teor2345@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zcash: 5.3.0 -> 5.4.2
Date: Tue, 21 Mar 2023 03:34:55 +0000
Message-ID: <216422.c1477235764@nixpkgs.nixlore.dev>
In-Reply-To: <216422@nixpkgs.nixlore.dev>
References: <216422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216422#issuecomment-1477235764
X-GitHub-Login: teor2345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~@centromere are you able to make whatever changes are needed here?~~

`zcashd` has released a security update recently, we should probably use that:
https://github.com/zcash/zcash/releases/tag/v5.4.2

Edit: I have updated this PR to the version with the security update.
