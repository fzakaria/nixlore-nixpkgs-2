From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anonymous NixOS modules (e.g. from flakes) cannot be disabled
Date: Fri, 26 Mar 2021 03:35:56 +0000
Message-ID: <114131.c807911679@nixpkgs.nixlore.dev>
In-Reply-To: <114131@nixpkgs.nixlore.dev>
References: <114131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114131#issuecomment-807911679
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been running into this and it is pretty frustrating. `disabledModules` becomes very hard to use with flakes. Not really sure how this could be solved though, I don't think it's possible to compare anonymous functions.
