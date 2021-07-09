From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: disable no-semantic-interposition on darwin
Date: Fri, 09 Jul 2021 19:07:36 +0000
Message-ID: <129669.c877398947@nixpkgs.nixlore.dev>
In-Reply-To: <129669@nixpkgs.nixlore.dev>
References: <129669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129669#issuecomment-877398947
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, I see that [python 3.9.6](https://docs.python.org/release/3.9.6/whatsnew/changelog.html#python-3-9-6-final) is out.  Perhaps [one of the fixes](https://bugs.python.org/issue43568) might be related to the `___isOSVersionAtLeast` error.
