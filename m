From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.mpv-playlistmanager: init at unstable-2021-03-09
Date: Mon, 19 Apr 2021 20:55:57 +0000
Message-ID: <119898.c822779115@nixpkgs.nixlore.dev>
In-Reply-To: <119898@nixpkgs.nixlore.dev>
References: <119898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119898#issuecomment-822779115
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think most of the other mpv scripts to not need a C compiler but use `stdenv`; worth patching in another PR?
