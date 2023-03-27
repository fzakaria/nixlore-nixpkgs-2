From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] imagemagick: 7.1.1-4 -> 7.1.1-5
Date: Mon, 27 Mar 2023 21:16:49 +0000
Message-ID: <223316.c1485874129@nixpkgs.nixlore.dev>
In-Reply-To: <223316@nixpkgs.nixlore.dev>
References: <223316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223316#issuecomment-1485874129
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke at least `gscan2pdf`: https://github.com/NixOS/nixpkgs/issues/223446.
