From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqlcipher: enable JSON1 extension
Date: Fri, 14 Jan 2022 10:38:03 +0000
Message-ID: <154863.c1013003963@nixpkgs.nixlore.dev>
In-Reply-To: <154863@nixpkgs.nixlore.dev>
References: <154863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154863#issuecomment-1013003963
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 unfortunately the CFLAGS array isn't available but I saw that NIX_CFLAGS_COMPILE string is there. This may not be a great idea but it works :)
