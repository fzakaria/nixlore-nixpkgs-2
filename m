From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libation: init at 11.1.0
Date: Sun, 19 Nov 2023 19:35:03 +0000
Message-ID: <252999.r1738708714@nixpkgs.nixlore.dev>
In-Reply-To: <252999@nixpkgs.nixlore.dev>
References: <252999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252999#pullrequestreview-1738708714
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 252999` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- libation

Runs fine, but the build seems to produce a bunch of dlls and dylibs on linux. Is this a feature that could be disabled?
