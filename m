From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pesign: init at 116
Date: Mon, 25 Sep 2023 18:28:03 +0000
Message-ID: <256720.r1642768050@nixpkgs.nixlore.dev>
In-Reply-To: <256720@nixpkgs.nixlore.dev>
References: <256720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256720#pullrequestreview-1642768050
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

As suggested, I'd probably add linux as a platform to the expression, and add a comment stating that `efivar` currently is linux only.

Other than that, LGTM!

Reviewed-by: flokli <flokli@users.noreply.github.com>
