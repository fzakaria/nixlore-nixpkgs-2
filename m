From: "evenbrenden" <evenbrenden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] standardnotes: 3.3.3 -> 3.5.11
Date: Mon, 25 Jan 2021 13:44:03 +0000
Message-ID: <106392.c766825478@nixpkgs.nixlore.dev>
In-Reply-To: <106392@nixpkgs.nixlore.dev>
References: <106392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106392#issuecomment-766825478
X-GitHub-Login: evenbrenden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tasmo Any reason for not including https://github.com/tasmo/nixpkgs/commit/601784d1ec0665d625812e11bf69a7d5e88da514 in this (or a separate) PR? `libsecret` dependency is still missing on unstable. Doesn't look like it's about to added to the [appimage environment](https://github.com/AppImage/pkg2appimage/blob/master/excludelist) any time soon.
