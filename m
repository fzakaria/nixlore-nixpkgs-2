From: "duckpuppy" <duckpuppy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vhs: fails to run chromium when running readme demo
Date: Thu, 09 Mar 2023 01:56:24 +0000
Message-ID: <208002.c1461150086@nixpkgs.nixlore.dev>
In-Reply-To: <208002@nixpkgs.nixlore.dev>
References: <208002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208002#issuecomment-1461150086
X-GitHub-Login: duckpuppy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao @slinlee 

The PR for this breaks vhs on darwin, since chromium isn't supported on that platform
