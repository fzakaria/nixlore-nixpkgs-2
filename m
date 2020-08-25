From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lvm2: link against libblkid
Date: Tue, 25 Aug 2020 13:06:01 +0000
Message-ID: <96278.c680012759@nixpkgs.nixlore.dev>
In-Reply-To: <96278@nixpkgs.nixlore.dev>
References: <96278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96278#issuecomment-680012759
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current staging-next looks quite good. I suggest we merge that into master, and then have a staging-next iteration with this commit along with the systemd change (https://github.com/NixOS/nixpkgs/pull/94354).
