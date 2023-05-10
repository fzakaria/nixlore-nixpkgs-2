From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia-bin: 1.8.5 -> 1.9.0
Date: Wed, 10 May 2023 08:30:49 +0000
Message-ID: <230965.c1541574379@nixpkgs.nixlore.dev>
In-Reply-To: <230965@nixpkgs.nixlore.dev>
References: <230965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230965#issuecomment-1541574379
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then the patch has to be kept so that the `internet_required` meta-flag exists...

You are right. I was thinking that as the PR has been merged, the patch wasn't necessary anymore.
Turns out the 1.9.0 release has not received the change, so we need to keep our patch.
