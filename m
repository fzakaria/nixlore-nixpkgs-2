From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: do not remove regexp/syntax/make_perl_groups.pl
Date: Fri, 17 Mar 2023 12:15:02 +0000
Message-ID: <193493.c1473743491@nixpkgs.nixlore.dev>
In-Reply-To: <193493@nixpkgs.nixlore.dev>
References: <193493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193493#issuecomment-1473743491
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this as there was no feedback for some time and I’m no longer interested in this change — I’ve been using a custom unpatched Go derivation for builds (Go modules that are sometimes built by other developers that don’t use Nix), and it doesn’t really matter whether Go compiler used for programs in NixOS is patched or not.
