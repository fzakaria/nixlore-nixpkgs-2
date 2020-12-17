From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [20.09] nomad: 0.11.4 -> 0.11.8, 0.12.2 -> 0.12.9
Date: Thu, 17 Dec 2020 17:58:36 +0000
Message-ID: <106416.c747601243@nixpkgs.nixlore.dev>
In-Reply-To: <106416@nixpkgs.nixlore.dev>
References: <106416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106416#issuecomment-747601243
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM, but the last two commits made me realise that Nomad 0.11/0.12 was never pinned to go 1.14 in 20.09, see #96414.
Not sure what's the feeling on backporting that change too.

backported
