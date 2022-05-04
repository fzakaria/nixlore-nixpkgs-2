From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.nbclient: always disable tests, fixes #171493
Date: Wed, 04 May 2022 20:10:38 +0000
Message-ID: <171572.r962524297@nixpkgs.nixlore.dev>
In-Reply-To: <171572@nixpkgs.nixlore.dev>
References: <171572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171572#pullrequestreview-962524297
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would normally prefer to just disable the failing test that requires nbconvert, but @SuperSandro2000 it sounds like you have a more permanent fix in the works already?
