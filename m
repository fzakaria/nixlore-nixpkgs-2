From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manim: 0.16.0 -> 0.16.0.post0
Date: Fri, 19 Aug 2022 09:10:08 +0000
Message-ID: <182781.r1078524289@nixpkgs.nixlore.dev>
In-Reply-To: <182781@nixpkgs.nixlore.dev>
References: <182781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182781#pullrequestreview-1078524289
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Upstream authors forgot about adding one extra version requirement which should have been included in 0.16.0 release. That's why 0.16.0.post0 release has been added. Also with https://github.com/NixOS/nixpkgs/pull/187315 being merged build will succeed again.

Reviewed-by: mofrim <mofrim@users.noreply.github.com>
