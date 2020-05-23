From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update tensorflow-haskell dependencies.
Date: Sat, 23 May 2020 00:52:56 +0000
Message-ID: <88604.c632957986@nixpkgs.nixlore.dev>
In-Reply-To: <88604@nixpkgs.nixlore.dev>
References: <88604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88604#issuecomment-632957986
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build haskellPackages.tensorflow-proto
@GrahamcOfBorg build haskellPackages.tensorflow
@GrahamcOfBorg build haskellPackages.tensorflow-core-ops
@GrahamcOfBorg build haskellPackages.tensorflow-logging
@GrahamcOfBorg build haskellPackages.tensorflow-mnist
@GrahamcOfBorg build haskellPackages.tensorflow-opgen
@GrahamcOfBorg build haskellPackages.tensorflow-ops
