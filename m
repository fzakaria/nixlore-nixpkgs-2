From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta.nix, lib/types.nix: type check changes, more documentation
Date: Sun, 02 Oct 2022 12:22:55 +0000
Message-ID: <191171.c1264630791@nixpkgs.nixlore.dev>
In-Reply-To: <191171@nixpkgs.nixlore.dev>
References: <191171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191171#issuecomment-1264630791
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least in this case it “just” causes evaluation failures, and not hard-to-debug runtime locale problems, but the annoyance exists nonetheless.
