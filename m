From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpx: 2.5.2 -> 2.6.7
Date: Sun, 22 Nov 2020 23:16:40 +0000
Message-ID: <104538.c731863890@nixpkgs.nixlore.dev>
In-Reply-To: <104538@nixpkgs.nixlore.dev>
References: <104538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104538#issuecomment-731863890
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suggest not to remove the package, just remove the maintainer. Removal of package is breaking change.

- [x] build succeeds locally (NixOS)
- [x] produced binary works
- [x] diff looks fine
