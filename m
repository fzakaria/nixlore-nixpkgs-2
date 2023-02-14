From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kicad: 6.0.11 -> 7.0.0
Date: Tue, 14 Feb 2023 02:29:26 +0000
Message-ID: <215985.c1429018876@nixpkgs.nixlore.dev>
In-Reply-To: <215985@nixpkgs.nixlore.dev>
References: <215985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215985#issuecomment-1429018876
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

shot myself in the foot with #216182
KiCad's build fails to recognize a 4 section long version number for wxwidgets
there's a fix on their master branch already, i'll add the patches to this tomorrow
