From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Nixpkgs support for `dhall-to-nixpkgs`
Date: Wed, 17 Jun 2020 12:54:08 +0000
Message-ID: <89237.c645355454@nixpkgs.nixlore.dev>
In-Reply-To: <89237@nixpkgs.nixlore.dev>
References: <89237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89237#issuecomment-645355454
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can try to build everything with ofborg:

@GrahamcOfBorg build dhallPackages
