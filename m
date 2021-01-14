From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: Apply sys_getdents patch unconditionally
Date: Thu, 14 Jan 2021 03:42:41 +0000
Message-ID: <109331.c759905624@nixpkgs.nixlore.dev>
In-Reply-To: <109331@nixpkgs.nixlore.dev>
References: <109331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109331#issuecomment-759905624
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be based against the `staging` branch due to the large amount of rebuilds. See https://github.com/NixOS/ofborg/issues/463#issuecomment-617823601 for a basic script / walkthrough on how to do this without pinging loads of code owners.
