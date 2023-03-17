From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eludris: init at 0.3.3
Date: Fri, 17 Mar 2023 15:31:18 +0000
Message-ID: <220556.c1474018476@nixpkgs.nixlore.dev>
In-Reply-To: <220556@nixpkgs.nixlore.dev>
References: <220556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220556#issuecomment-1474018476
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I successfully built the package on x86_64-linux and `eludris --help` runs smoothly on that platform. However, the build appears to encounter issues on darwin. Although I am not familiar with darwin, it may share similarities with the problem described in https://github.com/nix-community/nixpkgs-fmt/issues/7.

----

Result of `nixpkgs-review pr 220556` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- eludris
