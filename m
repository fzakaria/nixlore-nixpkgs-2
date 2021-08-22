From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] binutils: 2.35.1 -> 2.38
Date: Sun, 22 Aug 2021 01:48:53 +0000
Message-ID: <134917.c903200420@nixpkgs.nixlore.dev>
In-Reply-To: <134917@nixpkgs.nixlore.dev>
References: <134917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134917#issuecomment-903200420
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alright, some of the last remaining failures are due to `libopcodes` build being broken, something's wrong with the new patch. I'm investigating.

And fixed!

Jobset: https://hydra.nixos.org/eval/1698252

Base Comparison: https://hydra.nixos.org/eval/1698252?compare=1698102
