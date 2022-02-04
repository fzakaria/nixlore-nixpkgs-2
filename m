From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: create a step-ca user
Date: Fri, 04 Feb 2022 14:21:14 +0000
Message-ID: <150886.c1030032780@nixpkgs.nixlore.dev>
In-Reply-To: <150886@nixpkgs.nixlore.dev>
References: <150886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150886#issuecomment-1030032780
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While it is possible to use this currently by only having the password be secret but keep the *encrypted* private key in the nix store I think this is strictly an improvement. Also other people have also complained about this on matrix. 

Would it be possible to merge this?
