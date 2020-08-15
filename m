From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrootenv: ignore SIGINT while waiting for child
Date: Sat, 15 Aug 2020 21:55:09 +0000
Message-ID: <95360.r468019740@nixpkgs.nixlore.dev>
In-Reply-To: <95360@nixpkgs.nixlore.dev>
References: <95360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95360#pullrequestreview-468019740
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could reproduce the bug and fix on my machine.

The other chrootenv apps I use seem to be working fine.
