From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glog: 0.4.0 -> 0.5.0, also enable tests
Date: Thu, 04 Nov 2021 01:06:47 +0000
Message-ID: <144561.c960352041@nixpkgs.nixlore.dev>
In-Reply-To: <144561@nixpkgs.nixlore.dev>
References: <144561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144561#issuecomment-960352041
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is enough to fix it:

@r-burns Great, that works:

```
-- Installing: /nix/store/1wq3a7wz01343izrwwk9hrxgz8syg633-glog-0.5.0/lib/cmake/glog/glog-modules.cmake
```

Would you be up for making the upstream PR, since you understand better what's going on?
