From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shards: 0.10.0 -> 0.11.0
Date: Thu, 11 Jun 2020 02:42:28 +0000
Message-ID: <89863.c642371402@nixpkgs.nixlore.dev>
In-Reply-To: <89863@nixpkgs.nixlore.dev>
References: <89863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89863#issuecomment-642371402
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice!

> Maybe we should try to work one something like crystal.withPackages that automatically selects the correct shards version?

How about simply slipstreaming the supported shards version into our crystal packages?
