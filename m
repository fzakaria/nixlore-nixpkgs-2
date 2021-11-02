From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Tuxedo Control Center
Date: Tue, 02 Nov 2021 09:15:07 +0000
Message-ID: <132206.c957250015@nixpkgs.nixlore.dev>
In-Reply-To: <132206@nixpkgs.nixlore.dev>
References: <132206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132206#issuecomment-957250015
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DerickEddington Thanks for the warm words. :) To my knowledge all Tuxedo laptops are Clevo laptops. I'm going to make another push to get this into nixpkgs soon. The main obstacle right now are:

- finding the right way to package the TCC electron app in a way that placates the nixpkgs maintainers,
- https://github.com/tuxedocomputers/tuxedo-control-center/issues/148

The first point I can probably defeat on my own. For the second, I would need some help from someone who actually knows the JS/Electron ecosystem.
