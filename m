From: "udf" <udf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdesktop: 2.7.4 -> 2.7.5
Date: Thu, 03 Jun 2021 20:41:29 +0000
Message-ID: <125538.c854164309@nixpkgs.nixlore.dev>
In-Reply-To: <125538@nixpkgs.nixlore.dev>
References: <125538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125538#issuecomment-854164309
X-GitHub-Login: udf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I added it. Try again

Seems the patch creates a patch file instead of patching the file, I think you meant to point to
https://raw.githubusercontent.com/gentoo/gentoo/1c91884873968997be4b0c954169d04dc839f1db/net-im/telegram-desktop/files/tdesktop-2.7.4-voice-crash.patch
and
https://raw.githubusercontent.com/gentoo/gentoo/1c91884873968997be4b0c954169d04dc839f1db/net-im/telegram-desktop/files/tdesktop-2.7.4-voice-ffmpeg44.patch
instead of the commit that adds those files.
