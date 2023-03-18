From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woodpecker-server: 0.15.6 -> 0.15.7
Date: Sat, 18 Mar 2023 16:51:02 +0000
Message-ID: <221665.r1347056462@nixpkgs.nixlore.dev>
In-Reply-To: <221665@nixpkgs.nixlore.dev>
References: <221665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221665#pullrequestreview-1347056462
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built successfully, `woodpecker-cli info` worked.

I do have a spurious log line whenever I run the executable though:
```
4:51PM ??? github.com/woodpecker-ci/woodpecker/cli/common/zerologger.go:20 > LogLevel = trace
```

Reviewed-by: ambroisie <ambroisie@users.noreply.github.com>
