From: "wildthyme" <wildthyme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python39Packages.lxml version is 4.7.1 but calibre-web insists on lxml<4.7.0
Date: Tue, 19 Apr 2022 18:52:25 +0000
Message-ID: <154352.c1102977968@nixpkgs.nixlore.dev>
In-Reply-To: <154352@nixpkgs.nixlore.dev>
References: <154352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154352#issuecomment-1102977968
X-GitHub-Login: wildthyme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recurs now that the constraint is <4.8.0 and the lxml version in nixpkgs has hit 4.8.0
```
> ERROR: Could not find a version that satisfies the requirement lxml<4.8.0,>=3.8.0 (from calibreweb) (from versions: none)
> ERROR: No matching distribution found for lxml<4.8.0,>=3.8.0
```
