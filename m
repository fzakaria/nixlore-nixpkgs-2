From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-20.09] openblas: 0.3.10 -> 0.3.12
Date: Mon, 01 Feb 2021 17:48:01 +0000
Message-ID: <108709.c771035192@nixpkgs.nixlore.dev>
In-Reply-To: <108709@nixpkgs.nixlore.dev>
References: <108709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108709#issuecomment-771035192
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be my preference to have it included and squashed, as it allows me to review the package without failure.

Also would fix runtime issues for people using more than 50 threads on a machine.
