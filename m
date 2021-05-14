From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ldgallery: build fails on Darwin
Date: Fri, 14 May 2021 03:31:42 +0000
Message-ID: <122681.c840981398@nixpkgs.nixlore.dev>
In-Reply-To: <122681@nixpkgs.nixlore.dev>
References: <122681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122681#issuecomment-840981398
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for testing :)
It looks like it's the `ldgallery-compiler` part that now has a build issue on Darwin. That's still progress!
I'm not sure of what causes that new issue though.
