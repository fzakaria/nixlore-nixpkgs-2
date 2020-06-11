From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "systemctl reboot" doesn't give programs a chance to ask to save
Date: Thu, 11 Jun 2020 22:04:36 +0000
Message-ID: <90155.c642954496@nixpkgs.nixlore.dev>
In-Reply-To: <90155@nixpkgs.nixlore.dev>
References: <90155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90155#issuecomment-642954496
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer Thanks. That's helps me a lot.

For anyone finding this issue and looking for a solution in a WM, [this script](https://github.com/5hir0kur0/dotfiles/blob/master/scripts/.local/bin/exit.sh) seems to be really nice, though I haven't got it fully working yet.
