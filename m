From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket,racket-minimal: 8.8 -> 8.9
Date: Fri, 12 May 2023 13:07:14 +0000
Message-ID: <231457.c1545718916@nixpkgs.nixlore.dev>
In-Reply-To: <231457@nixpkgs.nixlore.dev>
References: <231457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231457#issuecomment-1545718916
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fyi: ofborg would have been able to auto-queue `racket` and `racket-minimal`, if you had called your commit
```
racket,racket-minimal: 8.8 -> 8.9
```
instead of
```
{racket,racket-minimal}: 8.8 -> 8.9
```

**Edit:** See https://github.com/NixOS/ofborg#automatic-building
