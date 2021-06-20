From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: activitywatch
Date: Sun, 20 Jun 2021 15:21:57 +0000
Message-ID: <127533.c864570492@nixpkgs.nixlore.dev>
In-Reply-To: <127533@nixpkgs.nixlore.dev>
References: <127533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127533#issuecomment-864570492
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It uses generators (like naersk and npmlock2nix), which aren't allowed in nixpkgs.

Furthermore, I tried to get it to run, but the web ui always had an error. I didn't try to debug it tho
