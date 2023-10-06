From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nscd/nscnd socket access errors
Date: Fri, 06 Oct 2023 11:04:22 +0000
Message-ID: <259352.c1750417062@nixpkgs.nixlore.dev>
In-Reply-To: <259352@nixpkgs.nixlore.dev>
References: <259352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259352#issuecomment-1750417062
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case, `/var/run` is a symlink to `../run`, so `/run`.
