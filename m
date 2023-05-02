From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Obsidian depends on an electron version that is EOL
Date: Tue, 02 May 2023 16:48:58 +0000
Message-ID: <158956.c1531810793@nixpkgs.nixlore.dev>
In-Reply-To: <158956@nixpkgs.nixlore.dev>
References: <158956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158956#issuecomment-1531810793
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...aaaaand obsidian 1.2.7 is now publicly available with electron 24; ~~whenever #229495 is merged this issue will go away~~ this was already fixed by #226591, it just didn't get backported to stable. (since 23.05 release is still several weeks away I don't know if it makes sense to backport?)
