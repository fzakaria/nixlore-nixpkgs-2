From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: 247.2 -> 247.3
Date: Thu, 04 Feb 2021 23:19:54 +0000
Message-ID: <111786.c773667627@nixpkgs.nixlore.dev>
In-Reply-To: <111786@nixpkgs.nixlore.dev>
References: <111786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111786#issuecomment-773667627
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With #110799 being merged, I pushed some cleanup fixes to remove the now-unused `/etc/systemd-mutable/system` paths and further simplify the amount of patching.
