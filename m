From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Julia: reinit at latest
Date: Tue, 29 Sep 2020 23:37:38 +0000
Message-ID: <98043.c701048519@nixpkgs.nixlore.dev>
In-Reply-To: <98043@nixpkgs.nixlore.dev>
References: <98043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98043#issuecomment-701048519
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

idk if this is helpful or not, but the build does succeed using the derivation from 1.3 (lightly modified), but 22 tests Fail (although 38530970 tests pass :): https://gist.github.com/tbenst/495998f0b7e1bfbac1c75ac2155ac528

Edit: should have specified that this is on 20.09
