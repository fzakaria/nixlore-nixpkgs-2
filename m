From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_18-bin: add darwin support
Date: Sun, 11 Dec 2022 12:21:24 +0000
Message-ID: <205584.c1345540614@nixpkgs.nixlore.dev>
In-Reply-To: <205584@nixpkgs.nixlore.dev>
References: <205584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205584#issuecomment-1345540614
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ninjin I uploaded the test log [here](https://gist.github.com/wegank/79e4dc0a4ff7fa824c32fd6533a3bf8e). I don't see any major issue with numerical functions in 1.18, since all linear algebra tests pass. Also, the first error actually comes from `download`.
