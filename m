From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox caches might refer to garbage collected builds.
Date: Sat, 17 Apr 2021 06:51:29 +0000
Message-ID: <119439.c821778272@nixpkgs.nixlore.dev>
In-Reply-To: <119439@nixpkgs.nixlore.dev>
References: <119439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119439#issuecomment-821778272
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might able to generate `gToolkitBuildID` from `$out`. What is the restrictions of `gToolkitBuildID`?  Only numbers? Should it be monotonic?
