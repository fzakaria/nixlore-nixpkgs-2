From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-boot: Cannot run nixos-rebuild switch
Date: Tue, 08 Sep 2020 13:56:47 +0000
Message-ID: <97433.c688892987@nixpkgs.nixlore.dev>
In-Reply-To: <97433@nixpkgs.nixlore.dev>
References: <97433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97433#issuecomment-688892987
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did someone poke inside `bootctl` source/docs on when it does `exit 1`? I'd prefer understanding the exit code instead of just ignoring it…
