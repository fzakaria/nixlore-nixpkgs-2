From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: fix link to kodi-19.0 announcement
Date: Sat, 03 Jul 2021 16:49:42 +0000
Message-ID: <129153.c873436089@nixpkgs.nixlore.dev>
In-Reply-To: <129153@nixpkgs.nixlore.dev>
References: <129153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129153#issuecomment-873436089
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI failed because... apparently we're maintaining the release notes both in markdown *and* docbook, and if the two formats have different content the build fails? (/me confused.)
