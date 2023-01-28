From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-rapidjson: disable check of overridden rapidjson
Date: Sat, 28 Jan 2023 10:00:47 +0000
Message-ID: <213082.c1407363554@nixpkgs.nixlore.dev>
In-Reply-To: <213082@nixpkgs.nixlore.dev>
References: <213082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213082#issuecomment-1407363554
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 213082` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python311Packages.cirq
- python311Packages.cirq-rigetti
- python311Packages.pyquil

  7 packages built:

- python310Packages.cirq
- python310Packages.cirq-rigetti
- python310Packages.pyquil
- python310Packages.python-rapidjson
- python310Packages.rpcq
- python311Packages.python-rapidjson
- python311Packages.rpcq
