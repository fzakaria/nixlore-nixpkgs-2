From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libreoffice-fresh: 7.5.4.1 -> 7.6.2.1
Date: Thu, 28 Sep 2023 14:11:13 +0000
Message-ID: <257688.c1739309892@nixpkgs.nixlore.dev>
In-Reply-To: <257688@nixpkgs.nixlore.dev>
References: <257688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257688#issuecomment-1739309892
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well we did end up commenting out `testTdf115013` too (also a data test so seems unfortunate, but I don't understand _what_ can be breaking that stuff)
