From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.Libsystem: add missing modulemaps
Date: Sat, 13 Aug 2022 23:02:58 +0000
Message-ID: <186251.c1214243147@nixpkgs.nixlore.dev>
In-Reply-To: <186251@nixpkgs.nixlore.dev>
References: <186251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186251#issuecomment-1214243147
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@viraptor I've tried to build this myself but it takes way too much disk space. It should be pretty safe since it only adds files, it doesn't modify them or remove them, so I'll go ahead and merge, but if you manage to build it after all leave a comment, we can always revert if there's issues.
