From: "bbqsrc" <bbqsrc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME fails with JWS verification error
Date: Tue, 12 Jan 2021 14:13:44 +0000
Message-ID: <101445.c758681065@nixpkgs.nixlore.dev>
In-Reply-To: <101445@nixpkgs.nixlore.dev>
References: <101445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101445#issuecomment-758681065
X-GitHub-Login: bbqsrc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just straight up deleting `/var/lib/acme` helped though. Think about what you're doing before you do this, but for me it didn't matter if things didn't work. 😛 

Fortunately though, it did.
