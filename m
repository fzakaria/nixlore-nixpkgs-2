From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RStudio doesn't build anymore
Date: Thu, 12 May 2022 13:31:38 +0000
Message-ID: <172313.c1124999960@nixpkgs.nixlore.dev>
In-Reply-To: <172313@nixpkgs.nixlore.dev>
References: <172313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172313#issuecomment-1124999960
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisecting is very hard because there are a lot of commits where even some dependencies don't build. I'm trying https://github.com/timokau/nix-bisect, but it has bugs.
