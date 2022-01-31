From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ete3: init at 3.1.2
Date: Mon, 31 Jan 2022 19:55:19 +0000
Message-ID: <150972.r868348514@nixpkgs.nixlore.dev>
In-Reply-To: <150972@nixpkgs.nixlore.dev>
References: <150972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150972#pullrequestreview-868348514
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Just one more nit, suprised `nixpkgs-fmt` didn't catch it.

Also, could you squash your commits, so that you only have two? Something like
```commit
maintainers: add delehef
python3Packages.ete3: init at 3.1.2
```
would be perfect :)
