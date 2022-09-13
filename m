From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.cctz: fix build
Date: Tue, 13 Sep 2022 20:18:42 +0000
Message-ID: <180325.c1245913166@nixpkgs.nixlore.dev>
In-Reply-To: <180325@nixpkgs.nixlore.dev>
References: <180325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180325#issuecomment-1245913166
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> buildInputs = lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Foundation;

You have not updated here.
