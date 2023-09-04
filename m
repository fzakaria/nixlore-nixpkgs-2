From: "dzmitry-lahoda" <dzmitry-lahoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feat(npm): buildNpmPackage to aling with NPM specification and implementations for copying files
Date: Mon, 04 Sep 2023 22:40:32 +0000
Message-ID: <219673.c1705745077@nixpkgs.nixlore.dev>
In-Reply-To: <219673@nixpkgs.nixlore.dev>
References: <219673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219673#issuecomment-1705745077
X-GitHub-Login: dzmitry-lahoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Omitting the field will make it default to ["*"], which means it will include all files.` is default for files and it works when I set it.
