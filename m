From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exegol: init at 4.3.1
Date: Mon, 11 Dec 2023 10:56:22 +0000
Message-ID: <259785.c1849828271@nixpkgs.nixlore.dev>
In-Reply-To: <259785@nixpkgs.nixlore.dev>
References: <259785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259785#issuecomment-1849828271
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Usually the change to maintainers.nix is split into its own commit. Not sure if it's a hard requirement.

I think that the idea behind this requirement is to be able to revert the changes to `maintainers.nix` if one leaves. But nowadays the removal is usually done in a new commit. The same applies for the tool itself.
