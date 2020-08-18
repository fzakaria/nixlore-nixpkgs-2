From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hash missmatch while installing Processing 3.5.3
Date: Tue, 18 Aug 2020 00:55:17 +0000
Message-ID: <95719.c675188287@nixpkgs.nixlore.dev>
In-Reply-To: <95719@nixpkgs.nixlore.dev>
References: <95719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95719#issuecomment-675188287
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this problem was fixed here:  #91398, so it should be fixed for 20.09. Maybe the change could be backported to 20.03, but I'm not sure.
It will definitely work in unstable, if you are able to use that.
