From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Fri, 03 Mar 2023 13:36:08 +0000
Message-ID: <217585.c1453543711@nixpkgs.nixlore.dev>
In-Reply-To: <217585@nixpkgs.nixlore.dev>
References: <217585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217585#issuecomment-1453543711
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a goal for tbb is to update the default to the latest version, like @mweinelt tried in https://github.com/NixOS/nixpkgs/pull/214762. But half the packages currently fail.

@trofi can you recommend a stretegy for that? Should we just wait for now for more packages to become compatible? Maybe monitor how other distros handle it.
