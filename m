From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to create screenshots in KDE
Date: Tue, 06 Oct 2020 06:23:29 +0000
Message-ID: <99680.c704057316@nixpkgs.nixlore.dev>
In-Reply-To: <99680@nixpkgs.nixlore.dev>
References: <99680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99680#issuecomment-704057316
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`spectacle` needs to be in `environment.systemPackages`, that being said it seems like #99693 was created which would install spectacle by default when using KDE.
