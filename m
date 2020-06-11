From: "fkarg" <fkarg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tor-Browser does not build
Date: Thu, 11 Jun 2020 10:29:02 +0000
Message-ID: <90081.c642558302@nixpkgs.nixlore.dev>
In-Reply-To: <90081@nixpkgs.nixlore.dev>
References: <90081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90081#issuecomment-642558302
X-GitHub-Login: fkarg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, yes, it was the internet. Thank you for attempting to reproduce it!

Even though most things worked fine, certain ports are blocked. Since all other `nix`-related things worked, I did not consider this to be a problem.
Is it possible to generate a better error message in these cases?
