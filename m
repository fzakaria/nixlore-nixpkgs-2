From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_linux_package_set_=E2=80=93_hardened_kernels_re?= =?utf-8?q?lated_clean_up?=
Date: Tue, 02 Nov 2021 07:05:46 +0000
Message-ID: <137993.c957151958@nixpkgs.nixlore.dev>
In-Reply-To: <137993@nixpkgs.nixlore.dev>
References: <137993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137993#issuecomment-957151958
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a commit that automatically adds all hardened kernels to the `nixos` tests. I think that was the intention here, although `5_14` was missing (by accident I think?).
