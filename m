From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Add xdg-utils/bin to PATH
Date: Tue, 01 Mar 2022 15:36:50 +0000
Message-ID: <160462.c1055572843@nixpkgs.nixlore.dev>
In-Reply-To: <160462@nixpkgs.nixlore.dev>
References: <160462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160462#issuecomment-1055572843
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> thanks again for the look-over! =)

No problem (:

> depending on if this PR moves forward with the discussion here in thread^^

I think it's a strawman considering you aren't setting a new precedent. If someone has a better solution than the existing one they should make a PR for that. 

```
ckie@cookiemonster ~/git/nixpkgs -> rg makeBinPath.+xdg-utils | wc -l
17
```
