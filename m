From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suitesparse: rename fixDarwinDylibNames override
Date: Thu, 03 Sep 2020 02:22:19 +0000
Message-ID: <96982.c686193172@nixpkgs.nixlore.dev>
In-Reply-To: <96982@nixpkgs.nixlore.dev>
References: <96982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96982#issuecomment-686193172
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According the comment, we might be able to remove the whole `postInstall` and `fixDarwinDylibNames`.
