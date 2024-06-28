From: "niknetniko" <niknetniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_When_I_try_to_open_xxxfile._ipynb_in_pycharm_=EF=BC=8C_I_ge?= =?utf-8?q?t_the_error_=E2=80=9CJCEF_is_not_supported_in_this_env...?= =?utf-8?q?=E2=80=9D?=
Date: Fri, 28 Jun 2024 11:18:30 +0000
Message-ID: <109347.c2196666724@nixpkgs.nixlore.dev>
In-Reply-To: <109347@nixpkgs.nixlore.dev>
References: <109347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109347#issuecomment-2196666724
X-GitHub-Login: niknetniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @niknetniko the issue is still present, and it seems to be caused by some version mismatch:

Which version of PyCharm/Intellij are you using? And which JDK are you using?

While the versions do become incompatible sometimes when the IDEs are bumped, since https://github.com/NixOS/nixpkgs/pull/309447 was merged, everything works for me.
