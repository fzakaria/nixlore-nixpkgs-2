From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchelf: 0.9 -> 0.11
Date: Tue, 09 Jun 2020 15:20:41 +0000
Message-ID: <89927.c641366638@nixpkgs.nixlore.dev>
In-Reply-To: <89927@nixpkgs.nixlore.dev>
References: <89927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89927#issuecomment-641366638
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that tests might fail on darwin, not sure why it's even built for it, so let's make sure that it at least builds.
