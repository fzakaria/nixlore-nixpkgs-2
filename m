From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.71 -> 0.3.72
Date: Mon, 26 Jun 2023 18:37:49 +0000
Message-ID: <239979.c1608020929@nixpkgs.nixlore.dev>
In-Reply-To: <239979@nixpkgs.nixlore.dev>
References: <239979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239979#issuecomment-1608020929
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's failing in libwacom. You probably don't want to be building things on top of staging on slow machines :)
