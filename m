From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boinc: Make xss optional
Date: Sun, 04 Dec 2022 14:53:58 +0000
Message-ID: <203272.c1336431929@nixpkgs.nixlore.dev>
In-Reply-To: <203272@nixpkgs.nixlore.dev>
References: <203272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203272#issuecomment-1336431929
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there currently any situation in which the idle detection actually works? Reading https://github.com/BOINC/boinc/issues/2256, it sounds like it can't work when boinc runs under its own user.
