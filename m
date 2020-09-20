From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python2Packages.google_resumable_media: fix tests
Date: Sun, 20 Sep 2020 23:49:53 +0000
Message-ID: <97768.c695852542@nixpkgs.nixlore.dev>
In-Reply-To: <97768@nixpkgs.nixlore.dev>
References: <97768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97768#issuecomment-695852542
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the crc32 changes should be their own commit

```
crc32: enable static
```

otherwise LGTM
