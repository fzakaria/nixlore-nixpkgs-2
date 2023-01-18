From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_fxload:_updated_to_newer_version_from_libusb1?= =?utf-8?q?=E2=80=99s_examples?=
Date: Wed, 18 Jan 2023 17:15:58 +0000
Message-ID: <208253.c1387436395@nixpkgs.nixlore.dev>
In-Reply-To: <208253@nixpkgs.nixlore.dev>
References: <208253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208253#issuecomment-1387436395
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres  mind helping me with an issue? this PR is now on the unstable branch and it seems the `fxload` symlink was not created on `/run/current-system/sw/sbin` , what am I missing? 

the fxload package is there with the symlink working...just didn't apear on the current-system links
