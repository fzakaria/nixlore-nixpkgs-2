From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Akonadi Does Not Work
Date: Tue, 15 Feb 2022 23:26:54 +0000
Message-ID: <160145.c1040901048@nixpkgs.nixlore.dev>
In-Reply-To: <160145@nixpkgs.nixlore.dev>
References: <160145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160145#issuecomment-1040901048
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now this is really weird… What does `systemctl --user status 3370` say?
Do you have custom old units present in `~/.config/systemd/user`?
