From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Julia build system
Date: Tue, 03 Jan 2023 14:17:19 +0000
Message-ID: <208379.c1369819681@nixpkgs.nixlore.dev>
In-Reply-To: <208379@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379#issuecomment-1369819681
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for adding the version, but it still does not work for me, how should it be possible to access it now? In python I can use `(python3.withPackages ...).python.version` here neither `(...).julia.version` or directly `.version` do work (with the latest push).

I misunderstood: I thought you meant that `julia-bin.version` didn't work anymore...
