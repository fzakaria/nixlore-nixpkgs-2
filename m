From: "alarsyo" <alarsyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless-ng: fix web file upload
Date: Mon, 23 Aug 2021 20:31:59 +0000
Message-ID: <135442.c904102396@nixpkgs.nixlore.dev>
In-Reply-To: <135442@nixpkgs.nixlore.dev>
References: <135442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135442#issuecomment-904102396
X-GitHub-Login: alarsyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests seem to run fine for me, though the `result/log.html` mentioned in the manual doesn't get created (`result` symlinks to an empty store path for me)
