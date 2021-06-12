From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.black: 21.5b1 -> 21.6b0
Date: Sat, 12 Jun 2021 05:24:39 +0000
Message-ID: <126642.c860001930@nixpkgs.nixlore.dev>
In-Reply-To: <126642@nixpkgs.nixlore.dev>
References: <126642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126642#issuecomment-860001930
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just checking `nototools` (since it's taking forever to build) I think Black is only referenced in a pre-commit script, but it's in `requirements.txt` with everything else.
