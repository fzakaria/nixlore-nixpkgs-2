From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] awscli: 1.19.97 -> 1.20.25
Date: Sat, 21 Aug 2021 09:10:29 +0000
Message-ID: <134862.c903087208@nixpkgs.nixlore.dev>
In-Reply-To: <134862@nixpkgs.nixlore.dev>
References: <134862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134862#issuecomment-903087208
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks nixops
```
ERROR: Package 'botocore' requires a different Python: 2.7.18 not in '>= 3.6'
```
