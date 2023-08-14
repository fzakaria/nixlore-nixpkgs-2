From: "magnouvean" <magnouvean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g4music: init at 2.4
Date: Mon, 14 Aug 2023 18:07:39 +0000
Message-ID: <242943.c1677832981@nixpkgs.nixlore.dev>
In-Reply-To: <242943@nixpkgs.nixlore.dev>
References: <242943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242943#issuecomment-1677832981
X-GitHub-Login: magnouvean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the suggestions @uninsane! I have fixed these suggestions now and it all builds well on my end as well (I have tested). I did add the `gobject-introspection` as suggested, though I'm not sure if my system is set up correctly for it or something as the provided command didn't work on my end (this was before any build happened, so not due to the recipe), so I can't confirm if the aarch64 build succeeds.
