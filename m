From: "Francesco149" <Francesco149@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflare-dyndns: use toPythonApplication (fixes #198736)
Date: Thu, 03 Nov 2022 23:37:51 +0000
Message-ID: <198739.c1302792988@nixpkgs.nixlore.dev>
In-Reply-To: <198739@nixpkgs.nixlore.dev>
References: <198739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198739#issuecomment-1302792988
X-GitHub-Login: Francesco149
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000  see the updated commit https://github.com/NixOS/nixpkgs/commit/81bc5f7e4f9d0386d2be6773336b43c54098854e it's not using the relative path anymore.

it looks like it's intended to be used as a cli only.
