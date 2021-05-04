From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stutter: move overrides into configuration-common.nix
Date: Tue, 04 May 2021 10:50:27 +0000
Message-ID: <121669.c831850959@nixpkgs.nixlore.dev>
In-Reply-To: <121669@nixpkgs.nixlore.dev>
References: <121669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121669#issuecomment-831850959
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disagree, this is to get this to build at all (otherwise tests fail).

Side note: we probably want a shorthand for this, since this type of override is kind of common.
