From: "samoht9277" <samoht9277@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cairo-lang: init at 2.0.0
Date: Wed, 28 Jun 2023 20:37:18 +0000
Message-ID: <240400.c1612072047@nixpkgs.nixlore.dev>
In-Reply-To: <240400@nixpkgs.nixlore.dev>
References: <240400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240400#issuecomment-1612072047
X-GitHub-Login: samoht9277
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@figsoda, yes.

First of all, the build version is the actual one, also when checking [#236447](https://github.com/NixOS/nixpkgs/pull/236447), it doesn't seem to compile the actual language. This version compiles from source with the latest version.

We even tried to run [#236447](https://github.com/NixOS/nixpkgs/pull/236447), but it doesn't even work. Should we update that package with the correspondent build instructions, or shall we proceed to continue on this package?
