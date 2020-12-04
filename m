From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python: python2 -> python3
Date: Fri, 04 Dec 2020 00:27:37 +0000
Message-ID: <104803.c738470285@nixpkgs.nixlore.dev>
In-Reply-To: <104803@nixpkgs.nixlore.dev>
References: <104803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104803#issuecomment-738470285
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be a breaking change and its benefits are limited to better identifying packages that still depend on `python2` but were pointing to `python`.
