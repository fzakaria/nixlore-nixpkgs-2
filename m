From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk.withExtraComponents: fails due to missing libcrypt
Date: Thu, 30 Mar 2023 09:22:05 +0000
Message-ID: <223805.c1489977712@nixpkgs.nixlore.dev>
In-Reply-To: <223805@nixpkgs.nixlore.dev>
References: <223805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223805#issuecomment-1489977712
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jboyens That's so annoying. I had opened this 7 hours prior to that: https://github.com/NixOS/nixpkgs/pull/223806 

How can we avoid redundant work like this? I find this happens not-so-rarely when contributing to `nixpkgs` (a proposed PR submitted earlier is ignored in light of a newer PR introducing the same/similar work).

Leaving Open to try to make sure that I figure out how to avoid being leapfrogged or avoid leapfrogging.
