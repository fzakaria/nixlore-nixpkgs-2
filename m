From: "archer-65" <archer-65@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaylink: 5.6.1-59.184 -> 5.7.0-61.129
Date: Tue, 27 Jun 2023 17:00:26 +0000
Message-ID: <232415.c1609905162@nixpkgs.nixlore.dev>
In-Reply-To: <232415@nixpkgs.nixlore.dev>
References: <232415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232415#issuecomment-1609905162
X-GitHub-Login: archer-65
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm sorry I missed that. When I download the file and put it into $PWD which is in my case my local nixpkgs clone and run `nix-build -A displaylink` it still fails with the same error, what am I doing wrong?

You have to rename the archive as said by that message, and then prefetch the renamed archive.
