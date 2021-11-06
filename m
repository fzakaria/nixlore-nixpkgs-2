From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_testing_bcachefs, bcachefs-tools: upgrade
Date: Sat, 06 Nov 2021 21:44:25 +0000
Message-ID: <144930.c962513994@nixpkgs.nixlore.dev>
In-Reply-To: <144930@nixpkgs.nixlore.dev>
References: <144930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144930#issuecomment-962513994
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a ton of failures from nixpgs-review but I think that's from this being 5.15-based. I also noticed there's a test. It seems to work fine on x86_64 but I haven't been able to run it on x86_64
@GrahamcOfBorg test bcachefs
