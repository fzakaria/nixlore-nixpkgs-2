From: "kenranunderscore" <kenranunderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angband: add a nixos test
Date: Fri, 05 Aug 2022 19:18:54 +0000
Message-ID: <177563.c1206784041@nixpkgs.nixlore.dev>
In-Reply-To: <177563@nixpkgs.nixlore.dev>
References: <177563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177563#issuecomment-1206784041
X-GitHub-Login: kenranunderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I guess the above question isn't meant for me, but full disclosure: this was an opportunity for me to experiment with writing NixOS tests and I'm not really hung up on "getting this merged". I wasn't sure whether adding NixOS tests to simple packages - as opposed to modules - was even appropriate, as asked in https://discourse.nixos.org/t/when-are-prs-adding-nixos-tests-appropriate/19699.

I could also try and add some more behavior to the tests if that is missing, like checking if creating characters works and if those are saved in an accessible and writable location.

So feel free to close this, then I'd simply PR the maintainer change instead to fill the empty slot.)
