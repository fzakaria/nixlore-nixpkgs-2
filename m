From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeShellApplication: don't prefix empty PATH
Date: Mon, 22 Aug 2022 19:19:22 +0000
Message-ID: <187910.c1222809124@nixpkgs.nixlore.dev>
In-Reply-To: <187910@nixpkgs.nixlore.dev>
References: <187910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187910#issuecomment-1222809124
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are the extraneous newlines present to avoid rebuilds or something?

Yes, but also because it makes the rendered script look nicer
