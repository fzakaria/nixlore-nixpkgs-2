From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libraw: switch the default back to 0.20
Date: Sun, 24 Apr 2022 16:30:28 +0000
Message-ID: <170108.c1107874313@nixpkgs.nixlore.dev>
In-Reply-To: <170108@nixpkgs.nixlore.dev>
References: <170108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170108#issuecomment-1107874313
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the second commit packages (typically) get the same hashes as before and get substituted from cache, but I threw in those patches as well, as the rebuild amount isn't that high.
