From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: mark broken if !stdenv.buildPlatform.canExecute stdenv.hostPlatform
Date: Wed, 02 Aug 2023 04:45:27 +0000
Message-ID: <246643.c1661488517@nixpkgs.nixlore.dev>
In-Reply-To: <246643@nixpkgs.nixlore.dev>
References: <246643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246643#issuecomment-1661488517
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
git cherry-pick 3ca33e5ef4f8c3e24013905cf741330c9ace3a6c
git cherry-pick 64fe5a97f1938c3883273444f2e4252a3448a71e
```
