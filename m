From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/meta: add getLicenseFromSpdxId function (resumed)
Date: Tue, 23 Nov 2021 09:00:02 +0000
Message-ID: <141856.c976298547@nixpkgs.nixlore.dev>
In-Reply-To: <141856@nixpkgs.nixlore.dev>
References: <141856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141856#issuecomment-976298547
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@IvarWithoutBones Is the "`UNLICENSED` means unfree" specification also apply to `buildDotNetModule`?

~If so, we may consider moving that variant from `yarn2nix_moretea` to `lib/meta`.~
(Maybe not, considering the possibility for the specification to change. )
