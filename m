From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix docker tools nix symlinks
Date: Fri, 19 Jun 2020 09:44:36 +0000
Message-ID: <91085.c646542623@nixpkgs.nixlore.dev>
In-Reply-To: <91085@nixpkgs.nixlore.dev>
References: <91085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91085#issuecomment-646542623
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lgtm, but there is a strange fail in the borg test in the python stuff that somehow does not look like it's really from your changes...
