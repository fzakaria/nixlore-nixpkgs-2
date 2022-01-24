From: "an-empty-string" <an-empty-string@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucommon: default to gnutls
Date: Mon, 24 Jan 2022 00:07:21 +0000
Message-ID: <156366.c1019599321@nixpkgs.nixlore.dev>
In-Reply-To: <156366@nixpkgs.nixlore.dev>
References: <156366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156366#issuecomment-1019599321
X-GitHub-Login: an-empty-string
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 I don't see any reason, at least in nixpkgs, to keep it around -- I only did it this way to be as non-(potentially)-disruptive as possible. I'd be happy with the change you linked too. (I'm personally most invested in just fixing the `twinkle` build.)
