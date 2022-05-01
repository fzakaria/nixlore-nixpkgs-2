From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Fix darwin-specific remove-systemconfiguration-dep patch
Date: Sun, 01 May 2022 01:42:28 +0000
Message-ID: <167671.c1114097394@nixpkgs.nixlore.dev>
In-Reply-To: <167671@nixpkgs.nixlore.dev>
References: <167671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167671#issuecomment-1114097394
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed darwin-specific remove-systemconfiguration-dep.patch and rebased onto latest merge-base master/staging.

I agree that the auto-updates are good to keep. Even for more complicated cases like this one the bot commit is a good starting point.
