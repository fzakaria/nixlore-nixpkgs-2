From: "epetousis" <epetousis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ifakelocation: init at 2022-06-15
Date: Sun, 21 Aug 2022 05:29:57 +0000
Message-ID: <184490.c1221472130@nixpkgs.nixlore.dev>
In-Reply-To: <184490@nixpkgs.nixlore.dev>
References: <184490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184490#issuecomment-1221472130
X-GitHub-Login: epetousis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this as a source-built package requires building the forked libimobiledevice-win32 libraries (their changes haven't been upstreamed and are required for libimobiledevice-net). Requires much more work.
