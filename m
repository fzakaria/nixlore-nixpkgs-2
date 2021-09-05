From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd v249
Date: Sun, 05 Sep 2021 19:22:51 +0000
Message-ID: <131618.c913213193@nixpkgs.nixlore.dev>
In-Reply-To: <131618@nixpkgs.nixlore.dev>
References: <131618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131618#issuecomment-913213193
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can this commit be split on its components? Some of them are not critical IIANW.

Most of these (except some of the test fixes) would be all world rebuilds on its own. As long as this PR is not squashed, but merged, I don't think it makes more sense to split this further.
