From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Darwin platform versions
Date: Mon, 08 Feb 2021 07:28:23 +0000
Message-ID: <111988.c774934769@nixpkgs.nixlore.dev>
In-Reply-To: <111988@nixpkgs.nixlore.dev>
References: <111988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111988#issuecomment-774934769
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the debugging commit the evaluation error is visible:
```
darwinPlatform: unknown platform for x86_64-unknown-linux-gnu
```

Is there an idiom for platform configuration that doesn't apply to all platforms?
