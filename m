From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorboard: 2.11.0 -> 2.13.0
Date: Wed, 03 May 2023 14:30:09 +0000
Message-ID: <227957.c1533130687@nixpkgs.nixlore.dev>
In-Reply-To: <227957@nixpkgs.nixlore.dev>
References: <227957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227957#issuecomment-1533130687
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does tensorflow actually break with this newer tensorboard version? If not we could use `pythonRelaxDeps` and save the tensorflow upgrade to a future pr
