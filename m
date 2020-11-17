From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal: refactor and add 0.35.1
Date: Tue, 17 Nov 2020 01:02:52 +0000
Message-ID: <103987.c728581509@nixpkgs.nixlore.dev>
In-Reply-To: <103987@nixpkgs.nixlore.dev>
References: <103987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103987#issuecomment-728581509
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @peterhoeg, split is done. I think we could also remove crystal-0.32 if scry builds and works on 0.33. (However from their commit log it seems it isn't compatible with 0.34 until next release)

I am currently building shards but since I don't have my previous builds of crystal (0.32-0.34) it will take a while. unu
