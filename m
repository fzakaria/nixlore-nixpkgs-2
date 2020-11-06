From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maxima: 5.42.2 -> 5.44.0
Date: Fri, 06 Nov 2020 19:41:18 +0000
Message-ID: <102861.r525441026@nixpkgs.nixlore.dev>
In-Reply-To: <102861@nixpkgs.nixlore.dev>
References: <102861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102861#pullrequestreview-525441026
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

potential regression with sage

```
https://github.com/NixOS/nixpkgs/pull/102861
2 packages failed to build:
sage sageWithDoc

3 packages built:
maxima maxima-ecl wxmaxima
```

cc @timokau
