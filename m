From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Update Haskell package set to Stackage Nightly 2021-04-06 (plus other fixes)
Date: Fri, 16 Apr 2021 11:40:08 +0000
Message-ID: <118923.c821115660@nixpkgs.nixlore.dev>
In-Reply-To: <118923@nixpkgs.nixlore.dev>
References: <118923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118923#issuecomment-821115660
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just wanted to remark that HLS 1.1.0 is at this stage half-released to hackage. That means we need to pin down all already released dependencies for 1.1.0 so that they stay compatible with HLS 1.0.0. This shouldn‘t be hard to do, but sadly I am very busy with work today so I cannot guarantee that I can fix this until this evening.
