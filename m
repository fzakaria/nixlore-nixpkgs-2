From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libressl: 3.2.5 -> 3.4.0, enable tests, add patch for CVE-2021-41581
Date: Sun, 17 Oct 2021 18:20:10 +0000
Message-ID: <139545.c945171030@nixpkgs.nixlore.dev>
In-Reply-To: <139545@nixpkgs.nixlore.dev>
References: <139545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139545#issuecomment-945171030
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I re-checked some builds, also the main lib on aarch64-linux.  At this point we could do more minor updates (3.4.1, 3.2.7), but I don't want to block this PR on that point: https://www.libressl.org/releases.html
