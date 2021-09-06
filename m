From: "parthy" <parthy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtualbox: fix audio driver loading
Date: Mon, 06 Sep 2021 19:24:12 +0000
Message-ID: <136048.c913822177@nixpkgs.nixlore.dev>
In-Reply-To: <136048@nixpkgs.nixlore.dev>
References: <136048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136048#issuecomment-913822177
X-GitHub-Login: parthy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So could be removing those special path substitutions be the better solution? I have to verify properly, but it seems to work as well.
