From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] perlPackages.TclpTk: init at 1.09
Date: Thu, 02 Jun 2022 18:52:23 +0000
Message-ID: <175775.c1145202622@nixpkgs.nixlore.dev>
In-Reply-To: <175775@nixpkgs.nixlore.dev>
References: <175775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175775#issuecomment-1145202622
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@agbrooks sorry for the noise here. Turns out I just needed a specific incantation of makeMakerFlags for Tcl to work on nixos.
