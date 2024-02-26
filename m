From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xbar: init at 2.1.7-beta
Date: Mon, 26 Feb 2024 18:27:52 +0000
Message-ID: <209794.c1964851547@nixpkgs.nixlore.dev>
In-Reply-To: <209794@nixpkgs.nixlore.dev>
References: <209794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209794#issuecomment-1964851547
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw I had a look at how to compile this on OSX and apparently it requires nodejs (ok), go (ok), and "wails"? some kind of golang library which lets you write osx guis in go & html? It exists in nixpkgs, but currently linux only, which is *ironic* to say the least.
