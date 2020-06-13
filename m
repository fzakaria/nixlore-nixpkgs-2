From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add python packages for fake-useragent, scrapy-fake-useragent, scrapy-deltafetch, scrapy-splash
Date: Sat, 13 Jun 2020 22:05:03 +0000
Message-ID: <90071.r430170988@nixpkgs.nixlore.dev>
In-Reply-To: <90071@nixpkgs.nixlore.dev>
References: <90071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90071#pullrequestreview-430170988
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/90071
3 packages failed to build:
python38Packages.scrapy-deltafetch python38Packages.scrapy-fake-useragent python38Packages.scrapy-splash

6 packages built:
python27Packages.fake-useragent python37Packages.fake-useragent python37Packages.scrapy-deltafetch python37Packages.scrapy-fake-useragent python37Packages.scrapy-splash python38Packages.fake-useragent
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
