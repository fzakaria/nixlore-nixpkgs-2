From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: fix feature flags
Date: Sat, 18 Mar 2023 13:44:23 +0000
Message-ID: <221450.c1474855590@nixpkgs.nixlore.dev>
In-Reply-To: <221450@nixpkgs.nixlore.dev>
References: <221450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221450#issuecomment-1474855590
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the intent was possibly to enable Pipewire support while running under Xwayland? But the original issue mentioned running under Ozone, so a less than ideal fix seems fine.
