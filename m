From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop.tg_owt: unpin openssl_1_1
Date: Tue, 02 May 2023 12:11:08 +0000
Message-ID: <229392.c1531360991@nixpkgs.nixlore.dev>
In-Reply-To: <229392@nixpkgs.nixlore.dev>
References: <229392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229392#issuecomment-1531360991
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't apply to kotatogram as there were no releases in a year and you can't use newer webrtc with older software as it has no API stability guarantees.
