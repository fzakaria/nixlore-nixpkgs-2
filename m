From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: remove mention of test log
Date: Wed, 12 Jan 2022 01:28:28 +0000
Message-ID: <154390.c1010538091@nixpkgs.nixlore.dev>
In-Reply-To: <154390@nixpkgs.nixlore.dev>
References: <154390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154390#issuecomment-1010538091
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> would be nice to still have access to the logs documented somehow. do you know if `nix-store --read-log result` works?

Nice catch, it does work. I'll close this PR and open a new one changing it to that.
