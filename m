From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetch-kde-qt.sh: get sha256 from server
Date: Thu, 07 Jul 2022 15:03:41 +0000
Message-ID: <148121.c1177757217@nixpkgs.nixlore.dev>
In-Reply-To: <148121@nixpkgs.nixlore.dev>
References: <148121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148121#issuecomment-1177757217
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using this script to fetch kde desktop, applications and frameworks for quite some time (with the stash/restores needed to make the URL param compatible back with the previous script). I think if you could make it compatible with the previous `fetch.sh`s (`WGET_ARGS`), instead of this `BASE_URL` change, it'd be easier to get this merged. I'd like to see it.
