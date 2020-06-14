From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove sri hashes
Date: Sun, 14 Jun 2020 18:37:02 +0000
Message-ID: <89308.c643805003@nixpkgs.nixlore.dev>
In-Reply-To: <89308@nixpkgs.nixlore.dev>
References: <89308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89308#issuecomment-643805003
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good.  Should we revert your PR to get rid of base64 hashes?  I actually quite like them, as aside from being shorter they're also an external standard, unlike our homebrew base32 encoding scheme.
