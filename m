From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] glibcCross: use a libgcc built separately from gcc
Date: Mon, 14 Aug 2023 10:02:37 +0000
Message-ID: <247900.c1677039279@nixpkgs.nixlore.dev>
In-Reply-To: <247900@nixpkgs.nixlore.dev>
References: <247900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247900#issuecomment-1677039279
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built:

- [x] `tests.cross.sanity`

@Majiir, as the reporter of the bug which this fixes, would you mind verifying the fix?  If you can confirm that and approve this PR, I intend to merge it; then you won't need to carry a patch any longer.
