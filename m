From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] openjpeg 2.3.1 -> 2.4.0
Date: Wed, 13 Jan 2021 07:10:42 +0000
Message-ID: <109085.c759253820@nixpkgs.nixlore.dev>
In-Reply-To: <109085@nixpkgs.nixlore.dev>
References: <109085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109085#issuecomment-759253820
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no, I looked through the logs, citrix you have to `nix-store --add` an unfree package to the store for them to work
and the others just seemed to be broken
