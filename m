From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `libsForQt5.qt5.qtimageformats`: add dependencies `jasper`, `libmng`, and `libwebp`
Date: Sat, 16 Sep 2023 06:36:17 +0000
Message-ID: <255044.c1722153001@nixpkgs.nixlore.dev>
In-Reply-To: <255044@nixpkgs.nixlore.dev>
References: <255044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255044#issuecomment-1722153001
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this will make webp available for you, as *before* this PR the log says
```
  WEBP ................................... yes
    Using system libwebp ................. no
```
