From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intel-media-driver fails on 32bits
Date: Mon, 04 Oct 2021 12:35:50 +0000
Message-ID: <140471.c933440881@nixpkgs.nixlore.dev>
In-Reply-To: <140471@nixpkgs.nixlore.dev>
References: <140471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140471#issuecomment-933440881
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

🤔 I think I never tried compiling intel-media-driver on i686 but only fixed an eval error in nixGL. The problem seems to be that it compiles 64 bit code on 32 bit.
