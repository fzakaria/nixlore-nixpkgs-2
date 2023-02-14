From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon-bin: init at 32.0.0
Date: Tue, 14 Feb 2023 22:08:53 +0000
Message-ID: <216029.c1430440617@nixpkgs.nixlore.dev>
In-Reply-To: <216029@nixpkgs.nixlore.dev>
References: <216029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216029#issuecomment-1430440617
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is Pale Moon even maintained?

Latest release is from 2023-01-24 & added "full coverage of the ECMAScript 2016-2020 JavaScript specifications, with the exception of BigInt primitives". There's just no-one on the team with the time & Python(2,3) experience to migrate the build system: https://github.com/NixOS/nixpkgs/pull/204336#issuecomment-1336252606
