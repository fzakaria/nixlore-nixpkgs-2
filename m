From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting CAP_SYS_NICE=eip on vrcompositor-launcher crashes SteamVR
Date: Fri, 13 Jan 2023 14:03:24 +0000
Message-ID: <92798.c1381905345@nixpkgs.nixlore.dev>
In-Reply-To: <92798@nixpkgs.nixlore.dev>
References: <92798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92798#issuecomment-1381905345
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was working for me in the past, but seems broken again currently.
```
Fri Jan 13 14:01:11 GMT 2023 - Error: setcap of vrcompositor-launcher failed.
```

nixos-unstable @ a518c77148585023ff56022f09c4b2c418a51ef5
