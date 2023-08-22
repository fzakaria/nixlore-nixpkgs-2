From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_telegram-desktop_4.8.4_=E2=86=92_4.9.1?=
Date: Tue, 22 Aug 2023 06:31:25 +0000
Message-ID: <250682.c1687543570@nixpkgs.nixlore.dev>
In-Reply-To: <250682@nixpkgs.nixlore.dev>
References: <250682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250682#issuecomment-1687543570
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/244598

Due to telegram-desktop's use of unstable glib/glibmm which is not currently available in nixpkgs, we have to delay the update.
