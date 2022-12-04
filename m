From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwg-look: init at 0.1.2
Date: Sun, 04 Dec 2022 05:11:05 +0000
Message-ID: <169251.c1336324083@nixpkgs.nixlore.dev>
In-Reply-To: <169251@nixpkgs.nixlore.dev>
References: <169251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169251#issuecomment-1336324083
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah, no it's building gtk, and it's doing it on one core. that's wildly bad. By the way if you update this patch to 0.1.4 it will Just Work, seemingly!
