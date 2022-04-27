From: "malteneuss" <malteneuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prisma 3.12.0 is broken
Date: Wed, 27 Apr 2022 22:33:47 +0000
Message-ID: <170550.c1111544866@nixpkgs.nixlore.dev>
In-Reply-To: <170550@nixpkgs.nixlore.dev>
References: <170550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170550#issuecomment-1111544866
X-GitHub-Login: malteneuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DAlperin Thanks for that hint. I have to correct myself however. The issue seems to lie with the IntelliJ/Webstorm terminal, not direnv. Running direnv in a usual terminal window (like Alacritty) outside the IDE works fine. I'll probably open a ticket for the nix executable.
