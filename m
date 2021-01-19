From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bingrep: 0.8.2 -> 0.8.4
Date: Tue, 19 Jan 2021 11:11:27 +0000
Message-ID: <109909.c762774070@nixpkgs.nixlore.dev>
In-Reply-To: <109909@nixpkgs.nixlore.dev>
References: <109909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109909#issuecomment-762774070
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can also confirm that it builds, but I cannot inspect files anymore, everything fails with this error:

```
Malformed entity: Section 103 size (4211104) + addr (456) is out of bounds. Overflowed: false
```

Maybe it is fixed with the newer version 0.8.5, I will test it later.
