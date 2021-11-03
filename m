From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.elk.ELK-6: Fix evaluation
Date: Wed, 03 Nov 2021 22:15:41 +0000
Message-ID: <144522.c960226701@nixpkgs.nixlore.dev>
In-Reply-To: <144522@nixpkgs.nixlore.dev>
References: <144522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144522#issuecomment-960226701
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed that `nix-build -A nixosTests.elk.ELK-6.elkPackages.logstash` succeeds. Thanks again!
