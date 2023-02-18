From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `python3Packages.sqlalchemy-continuum`
Date: Sat, 18 Feb 2023 13:55:00 +0000
Message-ID: <216696.c1435674396@nixpkgs.nixlore.dev>
In-Reply-To: <216696@nixpkgs.nixlore.dev>
References: <216696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216696#issuecomment-1435674396
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tbh I'm only maintaining it on stable. Overlaying all dependencies to make it work is time consuming so I'm only doing just before a release.
If you want to have a try, here is how it can look like: https://github.com/symphorien/nixpkgs/commit/454f098b483861f300b64a78b8f5b14ec7f042f5
