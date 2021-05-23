From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovide: Build against amdvlk
Date: Sun, 23 May 2021 11:41:04 +0000
Message-ID: <123262.c846549077@nixpkgs.nixlore.dev>
In-Reply-To: <123262@nixpkgs.nixlore.dev>
References: <123262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123262#issuecomment-846549077
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it was caused by merging stage branch. I created two PRs, one for release-21.05 and one for master:

- https://github.com/NixOS/nixpkgs/pull/124140
- https://github.com/NixOS/nixpkgs/pull/124141
