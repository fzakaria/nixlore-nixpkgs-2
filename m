From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: warn users that drmSupport=false argument does nothing
Date: Sat, 07 May 2022 12:16:35 +0000
Message-ID: <171929.c1120199859@nixpkgs.nixlore.dev>
In-Reply-To: <171929@nixpkgs.nixlore.dev>
References: <171929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171929#issuecomment-1120199859
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can build w and w/o drmSupport on x86_64-linux

Of course.  But you still got `libclearkey.so` in the closure, didn't you?
