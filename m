From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_.github/workflows/check-commits.yml:_check_for_?= =?utf-8?q?the_existence_of_fixup=E2=80=A6?=
Date: Tue, 05 Apr 2022 09:28:28 +0000
Message-ID: <167312.c1088477554@nixpkgs.nixlore.dev>
In-Reply-To: <167312@nixpkgs.nixlore.dev>
References: <167312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167312#issuecomment-1088477554
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like you're trying to test this here, it won't actually work unless it is on master. As it doesn't need any of the `nixpkgs` code I'd suggest creating a personal repo to test it in, that is what I usually do.
