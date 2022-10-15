From: "fee1-dead" <fee1-dead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wolfram-engine: unable to log in unless with root account
Date: Sat, 15 Oct 2022 04:04:55 +0000
Message-ID: <195502.c1279651498@nixpkgs.nixlore.dev>
In-Reply-To: <195502@nixpkgs.nixlore.dev>
References: <195502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195502#issuecomment-1279651498
X-GitHub-Login: fee1-dead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could be worked around by moving `/root/.WolframEngine` to `/home/user/.WolframEngine`
