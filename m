From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.httpx: 0.19.0 -> 0.21.1
Date: Mon, 18 Oct 2021 06:23:31 +0000
Message-ID: <141974.c945403664@nixpkgs.nixlore.dev>
In-Reply-To: <141974@nixpkgs.nixlore.dev>
References: <141974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141974#issuecomment-945403664
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is that what's likely causing my failures on this for sanic envoy-reader and wapiti?

wapiti uses respx for testing. I'm not sure about sanic.
