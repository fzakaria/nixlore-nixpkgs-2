From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ventoy-bin: 1.0.72 -> 1.0.74
Date: Tue, 03 May 2022 18:34:47 +0000
Message-ID: <171306.c1116428959@nixpkgs.nixlore.dev>
In-Reply-To: <171306@nixpkgs.nixlore.dev>
References: <171306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171306#issuecomment-1116428959
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably to prevent copying that to the output, since it seems to unconditionally copy stuff later in the install script.

Result of `nixpkgs-review pr 171306` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- ventoy-bin
