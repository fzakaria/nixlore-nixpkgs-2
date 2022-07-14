From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix hdfview issue 179793 and bump hdfview to 3.1.4
Date: Thu, 14 Jul 2022 19:06:11 +0000
Message-ID: <180613.c1184798394@nixpkgs.nixlore.dev>
In-Reply-To: <180613@nixpkgs.nixlore.dev>
References: <180613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180613#issuecomment-1184798394
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HDFView 3.1.4 can build and run on:

- [x] x86_64-linux
- [x] aarch64-linux
- [x] x86_64-darwin
- [ ] aarch64-darwin: failing due to xnu broken, will work when the fix lands master
