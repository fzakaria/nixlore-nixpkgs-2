From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencascade-occt: 7.6.2 -> 7.8.1
Date: Wed, 21 Sep 2022 16:11:52 +0000
Message-ID: <149796.c1253927727@nixpkgs.nixlore.dev>
In-Reply-To: <149796@nixpkgs.nixlore.dev>
References: <149796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149796#issuecomment-1253927727
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meanwhile the package was updated to 7.6.2, on which prusa-slicer 2.5.0 strictly depends (meaning 7.6.3 would break that)
and pythonocc-core is also only at 7.6.2, which i think is supposed to be matched to the same version occt
