From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xorgserver: fixup build on *-darwin
Date: Mon, 06 Mar 2023 17:19:52 +0000
Message-ID: <219852.r1326816520@nixpkgs.nixlore.dev>
In-Reply-To: <219852@nixpkgs.nixlore.dev>
References: <219852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219852#pullrequestreview-1326816520
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Successfully builds

```
python310Packages.xvfbwrapper python311Packages.xvfbwrapper xorg.xinit xorg.xorgserver xquartz
```

on aarch64-darwin.

I don't know how useful that is though; we probably shouldn't spend our time on this.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
