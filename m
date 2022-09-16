From: "jamesla" <jamesla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform: 1.2.8 -> 1.2.9
Date: Fri, 16 Sep 2022 00:15:37 +0000
Message-ID: <190216.c1248776071@nixpkgs.nixlore.dev>
In-Reply-To: <190216@nixpkgs.nixlore.dev>
References: <190216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190216#issuecomment-1248776071
X-GitHub-Login: jamesla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zowoq thanks for the update but how do I use this? 

When I install this like:

```
  environment.systemPackages = with pkgs; [
    terraform 
  ];
```

I just get v1.0.11 ?
