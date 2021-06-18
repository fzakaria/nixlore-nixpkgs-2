From: "brian-dawn" <brian-dawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librealsense (and related python packages) unsupported on aarch64
Date: Fri, 18 Jun 2021 19:59:33 +0000
Message-ID: <127363.c864246369@nixpkgs.nixlore.dev>
In-Reply-To: <127363@nixpkgs.nixlore.dev>
References: <127363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127363#issuecomment-864246369
X-GitHub-Login: brian-dawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello!

I tried it and got similar errors building graphite, though I can get it to build when I use the `withoutCuda` versions of the libraries so maybe that's a good place to start? I'm not sure what the issue is unfortunately.
