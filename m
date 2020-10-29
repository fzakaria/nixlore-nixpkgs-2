From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fasmg: init at j27m
Date: Thu, 29 Oct 2020 13:07:41 +0000
Message-ID: <101868.c718740489@nixpkgs.nixlore.dev>
In-Reply-To: <101868@nixpkgs.nixlore.dev>
References: <101868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101868#issuecomment-718740489
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 you are trying to build on darwin using linux binary, from readme:

> The executable file for Windows is "fasmg.exe", while "fasmg" and "fasmg.x64"
> are for Linux in 32-bit and 64-bit format respectively. **The files for MacOS
> are at "source/macos/fasmg" and "source/macos/x64/fasmg".**
