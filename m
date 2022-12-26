From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.builder: init
Date: Mon, 26 Dec 2022 02:34:05 +0000
Message-ID: <206951.c1364825222@nixpkgs.nixlore.dev>
In-Reply-To: <206951@nixpkgs.nixlore.dev>
References: <206951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206951#issuecomment-1364825222
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure if disabling the build is needed since https://github.com/Mic92/nixpkgs-review/pull/291 is merged and nixpkgs-review users will not have to rebuild darwin.builder anymore, the only downside after nixpkgs-review is updated afaik would be the github labels which imo is not a big deal
