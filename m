From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] somafm-cli: init at 0.3.1
Date: Sat, 29 Aug 2020 13:39:51 +0000
Message-ID: <96388.r478128749@nixpkgs.nixlore.dev>
In-Reply-To: <96388@nixpkgs.nixlore.dev>
References: <96388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96388#pullrequestreview-478128749
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Just a nitpick: `stdenv.lib.makeBinPath` will make building the PATH a bit easier
