From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc/stdenv: Move non-stdenv hooks out of stdenv chapter
Date: Thu, 13 Oct 2022 18:56:02 +0000
Message-ID: <195796.r1141342410@nixpkgs.nixlore.dev>
In-Reply-To: <195796@nixpkgs.nixlore.dev>
References: <195796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195796#pullrequestreview-1141342410
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for this PR! The new arrangement seems clearer and more flexible.

It seems more sensible to mentioned about the out-of-`stdenv` hooks at the bottom instead of between the in-`stdenv` hooks.
