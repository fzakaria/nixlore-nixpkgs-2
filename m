From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] howard-hinnant-date: fix CMake include path
Date: Thu, 03 Nov 2022 16:44:07 +0000
Message-ID: <199323.c1302384737@nixpkgs.nixlore.dev>
In-Reply-To: <199323@nixpkgs.nixlore.dev>
References: <199323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199323#issuecomment-1302384737
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably better to patch the source than fixup the generated cmake file. Does https://github.com/HowardHinnant/date/pull/753 work here?
