From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] move-docs.sh: shellcheck 2166
Date: Tue, 20 Jul 2021 08:58:11 +0000
Message-ID: <130595.c883224242@nixpkgs.nixlore.dev>
In-Reply-To: <130595@nixpkgs.nixlore.dev>
References: <130595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130595#issuecomment-883224242
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your review!
I didn't mention it in every single PR but my idea was to try to get faster builds to verify that my changes at least build.
Once I have received feedback on the changes and it's a good idea to merge them, I will target staging. Before a merge, somebody for a hydra team signified that they want me to ask them to verify that the hydra build is good. The last stream of changes introduced regressions.
