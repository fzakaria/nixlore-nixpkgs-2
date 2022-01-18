From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove libraries relying on `use_2to3`
Date: Tue, 18 Jan 2022 22:56:26 +0000
Message-ID: <155516.c1015907418@nixpkgs.nixlore.dev>
In-Reply-To: <155516@nixpkgs.nixlore.dev>
References: <155516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155516#issuecomment-1015907418
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setuptools bump has been moved to https://github.com/NixOS/nixpkgs/pull/155531 from the `python-unstable`, so that python-unstable isn't blocked by so many hard failures
