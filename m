From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olm: 3.2.13 -> 3.2.14
Date: Wed, 28 Dec 2022 23:43:17 +0000
Message-ID: <208146.r1232077376@nixpkgs.nixlore.dev>
In-Reply-To: <208146@nixpkgs.nixlore.dev>
References: <208146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208146#pullrequestreview-1232077376
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Successfully built the library and tested pythonPackages.python-olm quickly. Based on the [changes](https://gitlab.matrix.org/matrix-org/olm/-/blob/3.2.14/CHANGELOG.rst) I don't expect any breakage.

I also launched a nixpkgs-review job, but due to the amount of packages depending on olm it will gonna take some time.

Reviewed-by: oxzi <oxzi@users.noreply.github.com>
