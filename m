From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shards: 0.10.0 -> 0.11.0
Date: Tue, 23 Jun 2020 05:09:26 +0000
Message-ID: <89863.c647911107@nixpkgs.nixlore.dev>
In-Reply-To: <89863@nixpkgs.nixlore.dev>
References: <89863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89863#issuecomment-647911107
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about simply slipstreaming the supported shards version into our crystal packages?

Actually, come to think of it, that's a bad idea.

Whatever work goes into it now, is going to be temporary in nature as v1.0 is supposed to launch sometime later this year after which we shouldn't have to care about all these breaking changes.
