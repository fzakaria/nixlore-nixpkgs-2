From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Find a way to reference NixOS options in CommonMark
Date: Tue, 22 Jun 2021 17:44:01 +0000
Message-ID: <127813.c866196078@nixpkgs.nixlore.dev>
In-Reply-To: <127813@nixpkgs.nixlore.dev>
References: <127813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127813#issuecomment-866196078
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a post-processor encounters a `nix` codefence, a `nix instantiate` could yield the attribute tree and post-process those links onto the end result globally.

If it's globally used (and it seams feasible), the usefulness of this is greatly enhanced, so :+1:
