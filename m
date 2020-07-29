From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: fixup of 322d13e
Date: Wed, 29 Jul 2020 11:45:50 +0000
Message-ID: <94046.c665616622@nixpkgs.nixlore.dev>
In-Reply-To: <94046@nixpkgs.nixlore.dev>
References: <94046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94046#issuecomment-665616622
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `CERT_PKIXVerifyCert`

~~Sounds like it might be related to https://bugzilla.mozilla.org/show_bug.cgi?id=1651505~~
Never mind, that's something else altogether.

> Is there a way to downgrade nss so at least I can get my VPN to work?

There is a nss_3_44 package now.
