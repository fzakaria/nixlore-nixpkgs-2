From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: Add `allowDHCP` option
Date: Sun, 29 Jan 2023 17:39:20 +0000
Message-ID: <209068.c1407725334@nixpkgs.nixlore.dev>
In-Reply-To: <209068@nixpkgs.nixlore.dev>
References: <209068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209068#issuecomment-1407725334
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative approach would have been to simply add the capability to the unit definition. Is that preferable as an alternative? I think having the minimal set of capabilities in place (as with this PR) is preferable.
