From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpuid: 20200427 -> 20201006
Date: Sat, 24 Oct 2020 16:05:34 +0000
Message-ID: <101562.c715959099@nixpkgs.nixlore.dev>
In-Reply-To: <101562@nixpkgs.nixlore.dev>
References: <101562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101562#issuecomment-715959099
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 

> This package should be marked linux only.

It lives in `os-specific/linux` and has `platforms = [ "i686-linux" "x86_64-linux" ];`. What else do you suggest?
