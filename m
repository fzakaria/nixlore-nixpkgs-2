From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libepoxy: disable glx on darwin by default
Date: Sat, 01 Jan 2022 19:09:16 +0000
Message-ID: <152995.c1003603283@nixpkgs.nixlore.dev>
In-Reply-To: <152995@nixpkgs.nixlore.dev>
References: <152995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152995#issuecomment-1003603283
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we're possibly going to want to enable this on a case-by-case basis why not make it a boolean package argument?
