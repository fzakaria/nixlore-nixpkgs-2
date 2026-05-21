From: "bentenjamin" <bentenjamin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: phoronix-test-suite: the test did not produce a result
Date: Thu, 21 May 2026 11:08:52 +0000
Message-ID: <221910.c4507581659@nixpkgs.nixlore.dev>
In-Reply-To: <221910@nixpkgs.nixlore.dev>
References: <221910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221910#issuecomment-4507581659
X-GitHub-Login: bentenjamin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found this [generic-packages](https://github.com/phoronix-test-suite/phoronix-test-suite/blob/master/pts-core/external-test-dependencies/xml/generic-packages.xml) file that lists all the required external dependency  _files_. I know [nix-index](https://github.com/nix-community/nix-index) exists to find packages that provide files which would help significantly, and maybe there is room for some automation
