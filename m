From: "datMaffin" <datMaffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 3.4.4 -> 3.5.0
Date: Wed, 11 May 2022 16:26:39 +0000
Message-ID: <171392.c1123991089@nixpkgs.nixlore.dev>
In-Reply-To: <171392@nixpkgs.nixlore.dev>
References: <171392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171392#issuecomment-1123991089
X-GitHub-Login: datMaffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone wonders why there is a `cacheDir` in their home directory. It seems to be this issue: https://github.com/nextcloud/desktop/issues/4483

*This comment is mainly added to help people that are also wondering about `cacheDir`. Hopefully this comment will come up when they are searching through issues and PRs for `cacheDir`.*
