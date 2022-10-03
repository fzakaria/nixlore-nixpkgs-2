From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phosh-mobile-settings: init at 0.21.1
Date: Mon, 03 Oct 2022 02:26:44 +0000
Message-ID: <193845.c1264849231@nixpkgs.nixlore.dev>
In-Reply-To: <193845@nixpkgs.nixlore.dev>
References: <193845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193845#issuecomment-1264849231
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay, i've got this working on sway now -- another DE that's about as distant from Phosh as is Plasma. i followed the instructions in in <doc/languages-frameworks/gnome.section.md> a bit more closely this time, so i think this shouldn't depend as much on the surrounding environment as before. a lot of the settings i'm guessing won't have an effect on non-phosh environments though (e.g. everything under the "compositor" tab probably only effects the phosh compositor, `phoc`).
