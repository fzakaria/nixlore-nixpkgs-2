From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brasero: added cdrtools dependency.
Date: Tue, 07 Jul 2020 14:15:23 +0000
Message-ID: <92143.c654893637@nixpkgs.nixlore.dev>
In-Reply-To: <92143@nixpkgs.nixlore.dev>
References: <92143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92143#issuecomment-654893637
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I replaced `cdrkit` with `cdrtools` and `brasero` works as expected.
Should we on the long term remove `cdrkit` from the repo and replace every occurence with `cdrtools`?
