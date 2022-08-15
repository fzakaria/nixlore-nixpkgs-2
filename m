From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colemak-dh: init at unstable-2022-08-07
Date: Mon, 15 Aug 2022 15:19:22 +0000
Message-ID: <185664.c1215144628@nixpkgs.nixlore.dev>
In-Reply-To: <185664@nixpkgs.nixlore.dev>
References: <185664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185664#issuecomment-1215144628
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > Phases that are not required but also don't break anything or take a significant time should be left alone.

Many packages in-tree do this, why shouldn't they be when appropriate? Furthermore, this doesn't seem to be something that there's a common consensus on, as I asked on Matrix and at least one person was fine with overriding `phases`. (Is this just an opinion?)
