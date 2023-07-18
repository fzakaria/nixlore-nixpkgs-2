From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite-cli: fix build
Date: Tue, 18 Jul 2023 12:08:34 +0000
Message-ID: <244153.c1640092108@nixpkgs.nixlore.dev>
In-Reply-To: <244153@nixpkgs.nixlore.dev>
References: <244153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244153#issuecomment-1640092108
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
FileNotFoundError: [Errno 2] No such file or directory: 'xcrun'
```

on aarch64-darwin. I don't have time to look into it now, but I can try fixing the darwin build later (probably tomorrow).
