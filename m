From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE partition manager does not work
Date: Tue, 25 Oct 2022 04:25:24 +0000
Message-ID: <196280.c1289959334@nixpkgs.nixlore.dev>
In-Reply-To: <196280@nixpkgs.nixlore.dev>
References: <196280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196280#issuecomment-1289959334
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dang I got got my this as well, thanks for the solution, really wish there was some kind of guard against this kind of thing though.

Edit: actually it still seems somewhat broken for me, the error still exists and while the polkit password prompt does pop up, and authenticates, it doesn't seem to find my disk.
