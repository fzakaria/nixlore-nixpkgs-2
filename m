From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: using magic-wormhole gives "ZIP does not support timestamps before 1980"
Date: Fri, 18 Mar 2022 21:10:47 +0000
Message-ID: <147840.c1072798060@nixpkgs.nixlore.dev>
In-Reply-To: <147840@nixpkgs.nixlore.dev>
References: <147840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147840#issuecomment-1072798060
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a fundamental flaw in zip files and its usage in the Magic Wormhole protocol. See https://github.com/magic-wormhole/magic-wormhole/issues/401 for an upstream tracking issue.
