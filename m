From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blackfire: init at 1.44.0
Date: Mon, 05 Oct 2020 06:31:21 +0000
Message-ID: <99601.c703427520@nixpkgs.nixlore.dev>
In-Reply-To: <99601@nixpkgs.nixlore.dev>
References: <99601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99601#issuecomment-703427520
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In my experience, separate files are better for automated updates

Hmm, then we maybe should make a directory for php extension derivations and start splitting out things from "the big file" of all packages and extensions that we have today.
