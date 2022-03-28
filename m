From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-telegram: add lottieconverter to path
Date: Mon, 28 Mar 2022 07:32:11 +0000
Message-ID: <162980.r922720088@nixpkgs.nixlore.dev>
In-Reply-To: <162980@nixpkgs.nixlore.dev>
References: <162980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162980#pullrequestreview-922720088
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Since `rlottie` (on which depends `lottieconverter`) is no longer marked as
unfree, it's fine to depend on it by default.

Reviewed-by: pacien <pacien@users.noreply.github.com>
