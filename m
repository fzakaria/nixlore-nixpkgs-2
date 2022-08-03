From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: 1.14.5 -> 1.14.6
Date: Wed, 03 Aug 2022 12:33:04 +0000
Message-ID: <184927.c1203889455@nixpkgs.nixlore.dev>
In-Reply-To: <184927@nixpkgs.nixlore.dev>
References: <184927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184927#issuecomment-1203889455
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test failure same as the [last time](https://github.com/NixOS/nixpkgs/pull/182314#pullrequestreview-1046448470):
```
SUMMARY: total=6; passed=5; skipped=0; failed=1; user=54.9s; system=29.9s; maxrss=26064
FAIL: xdg-desktop-portal/test-portals.test (Child process killed by signal 6)
```
