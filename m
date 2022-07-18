From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcre2: fix gitea websearch crashing when searching for a plain string
Date: Mon, 18 Jul 2022 06:24:01 +0000
Message-ID: <179444.c1186813052@nixpkgs.nixlore.dev>
In-Reply-To: <179444@nixpkgs.nixlore.dev>
References: <179444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179444#issuecomment-1186813052
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to have caused a regression in rspamd: https://github.com/NixOS/nixpkgs/pull/181908
