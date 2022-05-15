From: "elatov" <elatov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwbuilder fails to start on sway/wayland
Date: Sun, 15 May 2022 03:33:36 +0000
Message-ID: <171845.c1126852226@nixpkgs.nixlore.dev>
In-Reply-To: <171845@nixpkgs.nixlore.dev>
References: <171845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171845#issuecomment-1126852226
X-GitHub-Login: elatov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anthr76 there was a change pushed last week, can you check if you no longer have to pass the `-p qt5.qtwayland` flag?
