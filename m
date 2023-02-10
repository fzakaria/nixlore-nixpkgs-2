From: "a-h" <a-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apache beam GCP would be awesome to have
Date: Fri, 10 Feb 2023 17:39:15 +0000
Message-ID: <167913.c1426131609@nixpkgs.nixlore.dev>
In-Reply-To: <167913@nixpkgs.nixlore.dev>
References: <167913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167913#issuecomment-1426131609
X-GitHub-Login: a-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was looking for a solution myself, the folks on the forum assisted, and I now have a working `shell.nix` that can use GCP (at least for accessing cloud storage, which is what I tested):

https://discourse.nixos.org/t/equivalent-of-pip-install-apache-beam-gcp/25377/5

Not exactly straightforward, and I couldn't work it out on my own without help, but it does work.
