From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: runCommand derivations have incorrect meta.position
Date: Fri, 04 Aug 2023 22:01:37 +0000
Message-ID: <237589.c1666220805@nixpkgs.nixlore.dev>
In-Reply-To: <237589@nixpkgs.nixlore.dev>
References: <237589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237589#issuecomment-1666220805
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably not completely solved yet (uses of `runCommand` without arguments would still have incorrect position information) but there's nothing actionable left to do so we might as well close it.
