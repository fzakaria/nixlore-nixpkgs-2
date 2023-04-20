From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roadrunner: init at 2023.2.2
Date: Thu, 20 Apr 2023 05:46:21 +0000
Message-ID: <227144.r1393243000@nixpkgs.nixlore.dev>
In-Reply-To: <227144@nixpkgs.nixlore.dev>
References: <227144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227144#pullrequestreview-1393243000
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

`buildGoModule` doesn't support `finalAttrs` pattern, so it's all good as it is now for me.

Reviewed-by: drupol <drupol@users.noreply.github.com>
