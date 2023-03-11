From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: plausible
Date: Sat, 11 Mar 2023 20:37:41 +0000
Message-ID: <220178.c1465011412@nixpkgs.nixlore.dev>
In-Reply-To: <220178@nixpkgs.nixlore.dev>
References: <220178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220178#issuecomment-1465011412
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there is a typo
```
sudo nixos-rebuild test -I nixkpgs=/home/jonaslanglotz/projects/kirillrdy/nixpkgs --fast
```

should be `-I nixpkgs`
