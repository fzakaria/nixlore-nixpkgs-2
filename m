From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macemu/sheepshaver: "You don't have ANSI C header files."
Date: Tue, 27 Apr 2021 17:13:03 +0000
Message-ID: <116615.c827771580@nixpkgs.nixlore.dev>
In-Reply-To: <116615@nixpkgs.nixlore.dev>
References: <116615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116615#issuecomment-827771580
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not strictly relevant, but since there is information about debugging headers here; If you're using clang and you want to debug includes, you want to use `-H` to show includes as they are used.

Keywords: `include debugging`, `debug include`, `print includes`
