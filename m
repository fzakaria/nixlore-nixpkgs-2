From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: omit build id
Date: Sun, 13 Dec 2020 19:24:38 +0000
Message-ID: <106648.c744055710@nixpkgs.nixlore.dev>
In-Reply-To: <106648@nixpkgs.nixlore.dev>
References: <106648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106648#issuecomment-744055710
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I also verified that, when disabling MODULE_SIG and SECURITY_LOCKDOWN_LSM, it seems the kernel is now reproducible)
