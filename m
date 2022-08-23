From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsimd: 7.5.0 -> 8.1.0
Date: Tue, 23 Aug 2022 03:31:22 +0000
Message-ID: <187380.c1223488239@nixpkgs.nixlore.dev>
In-Reply-To: <187380@nixpkgs.nixlore.dev>
References: <187380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187380#issuecomment-1223488239
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Filed https://github.com/xtensor-stack/xsimd/issues/807 . It looks like similar tests were already failing on macOS and is manually disabled, let's wait a little bit to see if we should also disable the newly failed test cases in 8.1.0
