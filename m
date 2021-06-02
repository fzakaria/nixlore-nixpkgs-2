From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tk-8_6: fix hash after tcl-8_6 update
Date: Wed, 02 Jun 2021 00:12:22 +0000
Message-ID: <125307.c852582387@nixpkgs.nixlore.dev>
In-Reply-To: <125307@nixpkgs.nixlore.dev>
References: <125307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125307#issuecomment-852582387
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: I haven't checked if this breaks any packages.

Also, after landing on master this should be backported to 21.05 because the hash is also broken there.
