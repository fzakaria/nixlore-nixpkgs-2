From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] fetchsvn: support hash parameter alongside sha256
Date: Sat, 05 Aug 2023 19:40:36 +0000
Message-ID: <247351.c1666589131@nixpkgs.nixlore.dev>
In-Reply-To: <247351@nixpkgs.nixlore.dev>
References: <247351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247351#issuecomment-1666589131
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank is there a particular reason why you added the backport label to #243568?

It's fine to backport, I am just curious^^

(And wondering if there is some other unrelated PR backport that is failing because of `hash` missing in `23.05` or something)
