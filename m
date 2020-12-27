From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gl-gsync-demo: init at 2020-12-27
Date: Sun, 27 Dec 2020 18:46:06 +0000
Message-ID: <107730.c751502644@nixpkgs.nixlore.dev>
In-Reply-To: <107730@nixpkgs.nixlore.dev>
References: <107730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107730#issuecomment-751502644
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream accepted my PR, tweaking NIX_LDFLAGS is no longer necessary.

I originally didn't put a version in because the package doesn't really have a version upstream but I guess might as well put in our pseudo-version.

Not sure why nixpkgs-review thinks it's marked as broken, it certainly is not. cc @Mic92
