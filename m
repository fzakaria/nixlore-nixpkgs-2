From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] howard-hinnant-date: fix CMake include path
Date: Thu, 03 Nov 2022 17:16:56 +0000
Message-ID: <199323.c1302430589@nixpkgs.nixlore.dev>
In-Reply-To: <199323@nixpkgs.nixlore.dev>
References: <199323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199323#issuecomment-1302430589
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's probably better to patch the source than fixup the generated cmake file. Does [HowardHinnant/date#753](https://github.com/HowardHinnant/date/pull/753) work here?

Yep, that works.
