From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-20.09] openblas: 0.3.10 -> 0.3.12
Date: Sun, 17 Jan 2021 10:58:38 +0000
Message-ID: <108709.c761771274@nixpkgs.nixlore.dev>
In-Reply-To: <108709@nixpkgs.nixlore.dev>
References: <108709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108709#issuecomment-761771274
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that on master there are commits and reversion etc, it seemed cleaner to me to just get the state of the package from master (`git checkout master -- …`). I just listed the contributing commits for reference,  so unless I misunderstand what you are saying, I am just doing what you describe in

>  it might be worthwhile to just bump the package on 20.09 instead of cherry-picking

am I? (I guess that wasn't well described in the PR description, sorry.)
