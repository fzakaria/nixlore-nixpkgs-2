From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python38: fix find_library patch logic
Date: Tue, 12 Jan 2021 03:09:15 +0000
Message-ID: <108601.c758364999@nixpkgs.nixlore.dev>
In-Reply-To: <108601@nixpkgs.nixlore.dev>
References: <108601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108601#issuecomment-758364999
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python2Packages.cffi is broken without this.
