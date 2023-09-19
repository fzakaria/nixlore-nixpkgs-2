From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: include libusb1 as a runtime dependency
Date: Tue, 19 Sep 2023 14:10:35 +0000
Message-ID: <256124.c1725681944@nixpkgs.nixlore.dev>
In-Reply-To: <256124@nixpkgs.nixlore.dev>
References: <256124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256124#issuecomment-1725681944
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`meta.mainProgram` has also been added, removing the warning that's produced when using this package with `lib.getExe`
