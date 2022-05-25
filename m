From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make-options-doc: Support Nix-provided declaration links
Date: Wed, 25 May 2022 16:42:07 +0000
Message-ID: <174460.c1137533455@nixpkgs.nixlore.dev>
In-Reply-To: <174460@nixpkgs.nixlore.dev>
References: <174460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174460#issuecomment-1137533455
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we remove the special cases for NixOS and Nixops? Or at least push them out of the XSL file

That is the goal, but we'll need a migration window where both methods are available, at least for NixOps.
