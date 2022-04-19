From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blas,lapack with mkl: amend libblas, libcblas, liblapack, liblapacke for darwin
Date: Tue, 19 Apr 2022 19:00:39 +0000
Message-ID: <168575.r946165074@nixpkgs.nixlore.dev>
In-Reply-To: <168575@nixpkgs.nixlore.dev>
References: <168575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168575#pullrequestreview-946165074
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is not the correct place for this change. The mkl expression creates symlinks, however, it does so only for Linux it seems.
