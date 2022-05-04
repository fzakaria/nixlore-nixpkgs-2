From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codeblocks: fix builds
Date: Wed, 04 May 2022 11:22:04 +0000
Message-ID: <154076.c1117196528@nixpkgs.nixlore.dev>
In-Reply-To: <154076@nixpkgs.nixlore.dev>
References: <154076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154076#issuecomment-1117196528
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mindavi Setting `-std=c++14` suffices. I'm checking if applying [this](https://sourceforge.net/p/codeblocks/code/12303/) patch also works.
