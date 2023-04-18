From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to resume from hibernate with systemd initrd using btrfs
Date: Tue, 18 Apr 2023 07:04:12 +0000
Message-ID: <213122.c1512551740@nixpkgs.nixlore.dev>
In-Reply-To: <213122@nixpkgs.nixlore.dev>
References: <213122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213122#issuecomment-1512551740
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is fixed, now that  https://github.com/systemd/systemd/pull/26348 has been merged, released, and packaged in NixOS.
