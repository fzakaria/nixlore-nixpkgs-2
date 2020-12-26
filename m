From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shellhub-agent: Add service and package expressions
Date: Sat, 26 Dec 2020 02:55:58 +0000
Message-ID: <104419.r558842788@nixpkgs.nixlore.dev>
In-Reply-To: <104419@nixpkgs.nixlore.dev>
References: <104419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104419#pullrequestreview-558842788
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would break out the package and service into 2 different ocmmits:
```
shellhub-agent: init at 0.4.2
nixos/shellhub-agent: init
```
