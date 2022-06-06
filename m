From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pyjwt: 2.3.0 -> 2.4.0
Date: Mon, 06 Jun 2022 17:36:14 +0000
Message-ID: <173284.c1147706002@nixpkgs.nixlore.dev>
In-Reply-To: <173284@nixpkgs.nixlore.dev>
References: <173284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173284#issuecomment-1147706002
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The status looked like this before `pytorch` came...

```
[6/826/837 built (16 failed),...
```

Around 50 % of the failures are AVX instructions-related.
