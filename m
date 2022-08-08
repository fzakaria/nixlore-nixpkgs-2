From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 22.1.4 -> 22.1.5
Date: Mon, 08 Aug 2022 20:08:00 +0000
Message-ID: <185699.c1208559131@nixpkgs.nixlore.dev>
In-Reply-To: <185699@nixpkgs.nixlore.dev>
References: <185699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185699#issuecomment-1208559131
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That most likely won't work, because the staging rebuilds are normally very large.  (and ofborg tries to merge with newest version of the target branch)
