From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Mon, 29 Nov 2021 17:59:42 +0000
Message-ID: <104457.r818135379@nixpkgs.nixlore.dev>
In-Reply-To: <104457@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#pullrequestreview-818135379
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

So I think this module looks good! The main thing that could also be added (and arguably should) is a NixOS test, especially because I don't really know how to properly test this or what an actual working configuration would look like.

If that's something you have the motivation to add, then awesome. But even if not, I'm still inclined to merge, because this module is useful even without a test. Let me know!

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
