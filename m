From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: lemmy
Date: Thu, 22 Jun 2023 19:39:27 +0000
Message-ID: <101777.c1603214351@nixpkgs.nixlore.dev>
In-Reply-To: <101777@nixpkgs.nixlore.dev>
References: <101777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101777#issuecomment-1603214351
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I just looked at the available options for NixOS 23.05 and noticed that there is no way of adding secret configuration options from a file to prevent them from being stored in the Nix store.
Since there are passwords for email, admin and the database it would be nice if this was possible.
