From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subversion: add patch for CVE-2020-17525
Date: Mon, 26 Apr 2021 00:46:59 +0000
Message-ID: <120562.c826432074@nixpkgs.nixlore.dev>
In-Reply-To: <120562@nixpkgs.nixlore.dev>
References: <120562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120562#issuecomment-826432074
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd rather just upgrade to 1.14.1 (e.g. 25379304243d929ce237ec08724b5a34b024bbd4). 1.12.x doesn't seem supported, we never had 1.13.x in nixpkgs and neither of the maintainers listed in the derivation seem to care too much about subversion and I don't blame them.
