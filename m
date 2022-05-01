From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] foomatic-db ppd files
Date: Sun, 01 May 2022 08:07:02 +0000
Message-ID: <133537.c1114164894@nixpkgs.nixlore.dev>
In-Reply-To: <133537@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537#issuecomment-1114164894
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed another update:

* updated `foomatic-db` to version `2022-03-27`
* rebased onto current `nixos-unstable` (e10da1c7f542515b609f8dfbcf788f3d85b14936)

All affected packages still build fine.

Tested `foomatic-db-ppds/Samsung/Samsung-ML-371x-Postscript-Samsung.ppd.gz` with printer "Samsung ML-3710ND" (with current NixOS unstable and with current NixOS 21.11).

Is there anything that can be done to help this pull request getting merged into `master`?
