From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.lektor fails to build: Could not find a version that satisfies the requirement mistune<2,>=0.7.0
Date: Mon, 19 Sep 2022 17:04:33 +0000
Message-ID: <191943.c1251299356@nixpkgs.nixlore.dev>
In-Reply-To: <191943@nixpkgs.nixlore.dev>
References: <191943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191943#issuecomment-1251299356
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And 3.4.0 introduces a new dependency on (at least) the unpackaged `deprecated` package.
