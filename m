From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkNextcloudDerivation: expose generic as function
Date: Mon, 06 Feb 2023 10:03:25 +0000
Message-ID: <214840.c1418818519@nixpkgs.nixlore.dev>
In-Reply-To: <214840@nixpkgs.nixlore.dev>
References: <214840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214840#issuecomment-1418818519
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and moving away from nextcloud{23,24,25}?

Please don't. Migrations are already non-trivial, adding yet another hurdle isn't worth it (also, I still remember the "better structuring" of the linuxKernel attributes and I still think the new attributes are a pain to work with).
