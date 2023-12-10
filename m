From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Add `nixos-rebuild repl`
Date: Sun, 10 Dec 2023 05:39:27 +0000
Message-ID: <242539.c1848865528@nixpkgs.nixlore.dev>
In-Reply-To: <242539@nixpkgs.nixlore.dev>
References: <242539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242539#issuecomment-1848865528
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added this

```
    # This is a very end user command, implemented using sub-optimal means.
    # You should feel free to improve its behavior, as well as resolve tech
    # debt in "breaking" ways. Humans adapt quite well.
```

I believe leaving this feature in an unmerged PR would be a waste (and the only alternative) and an obstacle to contributors who want to not only use, but also improve the feature. So I would suggest to merge this soon.
