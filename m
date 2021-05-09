From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't startup epiphany: can't bind mount
Date: Sun, 09 May 2021 12:23:12 +0000
Message-ID: <121603.c835796445@nixpkgs.nixlore.dev>
In-Reply-To: <121603@nixpkgs.nixlore.dev>
References: <121603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121603#issuecomment-835796445
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the log! I think I've found the culprit. I've opened #122333 which seems to fix it - please try it out.
