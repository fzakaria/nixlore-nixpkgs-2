From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: tls: 0.13.2 -> 0.14.0; x509: 0.14.0 -> 0.15.0; macaddr: 5.1.0 -> 5.2.0
Date: Tue, 28 Sep 2021 11:11:38 +0000
Message-ID: <139644.c929090017@nixpkgs.nixlore.dev>
In-Reply-To: <139644@nixpkgs.nixlore.dev>
References: <139644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139644#issuecomment-929090017
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl indeed that one touches similar libraries, and looks like more extensive in terms of updating dependencies of tls, but does not have the x509 update.
i suggest to close this one and add the x509 and macaddr update to the other one
