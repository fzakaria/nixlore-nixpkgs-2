From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-container: add containers.<name>.overlayMounts
Date: Wed, 25 Nov 2026 21:11:36 +0000
Message-ID: <148715.c7174736870@nixpkgs.nixlore.dev>
In-Reply-To: <148715@nixpkgs.nixlore.dev>
References: <148715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148715#issuecomment-7174736870
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


- Remove the `lib.mdDoc` calls when rebasing; option descriptions now take strings directly, and the helper no longer exists.
