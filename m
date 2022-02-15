From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqmi: 1.30.2 -> 1.30.4
Date: Tue, 15 Feb 2022 02:03:20 +0000
Message-ID: <160072.c1039771327@nixpkgs.nixlore.dev>
In-Reply-To: <160072@nixpkgs.nixlore.dev>
References: <160072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160072#issuecomment-1039771327
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change is weird but it does not affect us since we have not switched to building with Meson yet: https://gitlab.freedesktop.org/mobile-broadband/libqmi/-/merge_requests/298

We might be missing `help2man` dependency.
