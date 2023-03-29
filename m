From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-early-access: fix build error due to warning as errors
Date: Wed, 29 Mar 2023 12:43:11 +0000
Message-ID: <220931.c1488533041@nixpkgs.nixlore.dev>
In-Reply-To: <220931@nixpkgs.nixlore.dev>
References: <220931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220931#issuecomment-1488533041
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fixed!

Okay, so I know I suggested the patch you just used, but could you also add a short comment above the hook explaining its purpose?

That way its function is clear and if upstream changes what they're doing, then it's clear when the hook can be removed

Thank you!
