From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: 3.8.1 -> 3.8.2
Date: Mon, 25 Apr 2022 12:44:13 +0000
Message-ID: <168515.r951800245@nixpkgs.nixlore.dev>
In-Reply-To: <168515@nixpkgs.nixlore.dev>
References: <168515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168515#pullrequestreview-951800245
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM:

```
$ nixpkgs-review pr 168515 

...

2 packages built:
kubernetes-helm telepresence2
```

``` 
$ helm version
version.BuildInfo{Version:"v3.8.2", GitCommit:"6e3701edea09e5d55a8ca2aae03a68917630e91b", GitTreeState:"", GoVersion:"go1.17.9"}
```

Reviewed-by: bryanasdev000 <bryanasdev000@users.noreply.github.com>
