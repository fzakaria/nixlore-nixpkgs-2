From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python3Packages.httplib2: allow local networking on darwin
Date: Thu, 22 Apr 2021 15:24:39 +0000
Message-ID: <120201.c824939713@nixpkgs.nixlore.dev>
In-Reply-To: <120201@nixpkgs.nixlore.dev>
References: <120201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120201#issuecomment-824939713
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @NixOS/darwin-maintainers  or @SuperSandro2000 can you verify that this fixes the build?

```
nixpkgs-review pr 120201 --package python3Packages.httplib2
```
