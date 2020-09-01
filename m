From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: 1.2.1 -> 1.3.1-beta.1
Date: Tue, 01 Sep 2020 15:18:25 +0000
Message-ID: <95369.c684932132@nixpkgs.nixlore.dev>
In-Reply-To: <95369@nixpkgs.nixlore.dev>
References: <95369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95369#issuecomment-684932132
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build haskellPackages.HTF
@GrahamcOfBorg build haskellPackages.monoidal-containers
@GrahamcOfBorg build haskellPackages.insert-ordered-containers
@GrahamcOfBorg build haskellPackages.list-t
@GrahamcOfBorg build haskellPackages.superbuffer
@GrahamcOfBorg build haskellPackages.stm-containers
@GrahamcOfBorg build haskellPackages.Spock-core
@GrahamcOfBorg build haskellPackages.graphql-engine
@GrahamcOfBorg build haskellPackages.graphql-parser
@GrahamcOfBorg build haskellPackages.ci-info
@GrahamcOfBorg build haskellPackages.pg-client
@GrahamcOfBorg build hasura-graphql-engine
@GrahamcOfBorg build hasura-cli
