From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage-1 find-libs: initialise left to empty array
Date: Tue, 25 Aug 2020 10:40:05 +0000
Message-ID: <96259.r474353724@nixpkgs.nixlore.dev>
In-Reply-To: <96259@nixpkgs.nixlore.dev>
References: <96259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96259#pullrequestreview-474353724
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I see, thanks.  Works for me locally.

It's interesting that indexing an associative array (`seen`) does pass even before it "exists".

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
