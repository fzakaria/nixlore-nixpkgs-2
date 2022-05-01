From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ooniprobe-cli: init at 3.14.2
Date: Sun, 01 May 2022 06:14:53 +0000
Message-ID: <169277.r958547512@nixpkgs.nixlore.dev>
In-Reply-To: <169277@nixpkgs.nixlore.dev>
References: <169277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169277#pullrequestreview-958547512
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Change looks good

Builds, works

Tested:

```
ooniprobe run
ooniprobe list 4
ooniprobe geoip
ooniprobe info
ooniprobe run performance
```

Reviewed-by: davidak <davidak@users.noreply.github.com>
