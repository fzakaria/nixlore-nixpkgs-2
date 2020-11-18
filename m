From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.bayesian-optimization: disable for py2
Date: Wed, 18 Nov 2020 17:08:36 +0000
Message-ID: <104186.c729819664@nixpkgs.nixlore.dev>
In-Reply-To: <104186@nixpkgs.nixlore.dev>
References: <104186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104186#issuecomment-729819664
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you mind changing the commit to be:
```
python2Packages.bayesian-optimization: disable for py2
```

remove gives the impression that the package was removed altogether.
