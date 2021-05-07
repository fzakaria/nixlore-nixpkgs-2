From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django: fix CVE-2021-32052
Date: Fri, 07 May 2021 09:52:18 +0000
Message-ID: <121920.c834225169@nixpkgs.nixlore.dev>
In-Reply-To: <121920@nixpkgs.nixlore.dev>
References: <121920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121920#issuecomment-834225169
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverted from master as:

- 5dc5571a5a27b4b1bd9beea6debceebed93c6441
- 26cb44f97db998475190a1de6cae00b0b30a08b3

Pushed to staging as:

- 2e0b8acd823c1166d48097891368d59aac821e0d
- ae65aae7954a30be024da6c99575717db1e61a7a
