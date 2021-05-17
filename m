From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kicad contains broken symlink in share/metainfo
Date: Mon, 17 May 2021 03:02:20 +0000
Message-ID: <123299.c841947294@nixpkgs.nixlore.dev>
In-Reply-To: <123299@nixpkgs.nixlore.dev>
References: <123299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123299#issuecomment-841947294
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

woeps, sorry, i added that for kicad-unstable thinking it wouldn't affect the stable package to have a dead link there
(at least i think that's the issue, i'll look into it in a few hours)

(how does 0a0d1a5 relate to this issue? it's an erlang related change, which i don't think affects kicad)
