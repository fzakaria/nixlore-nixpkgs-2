From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustc: 1.65.0 -> 1.66.0
Date: Sat, 17 Dec 2022 22:21:54 +0000
Message-ID: <206270.c1356487905@nixpkgs.nixlore.dev>
In-Reply-To: <206270@nixpkgs.nixlore.dev>
References: <206270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206270#issuecomment-1356487905
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @tjni! we should be able to just remove the `#![deny(warnings)]` if upstream doesn't fix the issue before this gets into master
