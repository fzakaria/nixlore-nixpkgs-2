From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error building system when adding services.xserver.enable=true
Date: Tue, 07 Sep 2021 19:34:22 +0000
Message-ID: <136224.c914572122@nixpkgs.nixlore.dev>
In-Reply-To: <136224@nixpkgs.nixlore.dev>
References: <136224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136224#issuecomment-914572122
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed 

```
~/private/nixpkgs on nixpkgs-unstable •
$ git branch --contains 9e8fcb0184170a97b4d0a933783bd7c83aff2ab2
  master
* nixpkgs-unstable
```

@rnhmjoj the fix you pushed doesn't seem to solve this issue for some (?) of us
