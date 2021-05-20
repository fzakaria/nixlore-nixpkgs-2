From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beam-packages: drop erlang R18 R19 R20
Date: Thu, 20 May 2021 16:10:19 +0000
Message-ID: <123333.c845253882@nixpkgs.nixlore.dev>
In-Reply-To: <123333@nixpkgs.nixlore.dev>
References: <123333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123333#issuecomment-845253882
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebar3 0.16.0 (which just came out) drops support for OTP 21. Maybe we should consider doing the same since having multiple versions of rebar3 could get messy.
