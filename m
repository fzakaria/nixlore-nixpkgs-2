From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: check interface state files exist before acting on them
Date: Mon, 01 Jun 2020 09:00:06 +0000
Message-ID: <89159.r421693660@nixpkgs.nixlore.dev>
In-Reply-To: <89159@nixpkgs.nixlore.dev>
References: <89159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89159#pullrequestreview-421693660
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

IIUC this should happen when static routes are configured but no static addresses are given or vice versa. Can you confirm?

In any case this looks good. Thank you.

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>
