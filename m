From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inkscape: 1.0.2 -> 1.1
Date: Wed, 26 May 2021 00:11:10 +0000
Message-ID: <124333.c848361434@nixpkgs.nixlore.dev>
In-Reply-To: <124333@nixpkgs.nixlore.dev>
References: <124333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124333#issuecomment-848361434
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it has something to do with the fact that it is built as static library, needs `"-D2GEOM_BUILD_SHARED=ON"`.
