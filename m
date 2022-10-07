From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: init at 0.5.4 and replace curl-impersonate-bin
Date: Fri, 07 Oct 2022 23:35:04 +0000
Message-ID: <194310.c1272160515@nixpkgs.nixlore.dev>
In-Reply-To: <194310@nixpkgs.nixlore.dev>
References: <194310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194310#issuecomment-1272160515
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really have time to review this right now, but I did a skim over things and it seems like you have a better idea what you're doing in any case. :+1:  It's nice to have this.

I'm not sure the alias makes sense given that my expectation for -bin packages in general is that they provide (perhaps patched) upstream binaries?

What are the tests actually checking?
