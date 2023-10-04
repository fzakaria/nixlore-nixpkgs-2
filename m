From: "arkivm" <arkivm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix inkscape extensions
Date: Wed, 04 Oct 2023 23:38:34 +0000
Message-ID: <258885.c1747793277@nixpkgs.nixlore.dev>
In-Reply-To: <258885@nixpkgs.nixlore.dev>
References: <258885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258885#issuecomment-1747793277
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Filelock is listed as a dep for the Inkscape [extension manager](https://gitlab.com/inkscape/extras/extension-manager/-/blob/master/pyproject.toml#L15) and introduced [here](https://gitlab.com/inkscape/extras/extension-manager/-/commit/9a4acde6c1c028725187ff5972e29e0dbfa99b06).
