From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird, thunderbird-bin: 91.0.3 -> 91.1.0 [High security fixes]
Date: Thu, 09 Sep 2021 20:08:23 +0000
Message-ID: <137175.c916400782@nixpkgs.nixlore.dev>
In-Reply-To: <137175@nixpkgs.nixlore.dev>
References: <137175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137175#issuecomment-916400782
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This Security Adversary report suggests that the high-security memory safety bug also affects `v78.13` and is fixed in `v78.14`.
It would be great to also update `thunderbird-78` from `78.13.0` to `78.14.0`

https://www.mozilla.org/en-US/security/advisories/mfsa2021-42/
https://www.thunderbird.net/en-US/thunderbird/78.14.0/releasenotes/
