From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yle-dl: 2.31 -> 20200807
Date: Mon, 12 Oct 2020 16:05:38 +0000
Message-ID: <100191.c707209584@nixpkgs.nixlore.dev>
In-Reply-To: <100191@nixpkgs.nixlore.dev>
References: <100191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100191#issuecomment-707209584
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Please, update license to `licenses.gpl3Plus`, since `licenses.gpl3` is deprecated (https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206/4).
See https://github.com/aajanki/yle-dl/blob/3100fa5f4f82583d092e580930b84cd3214860f1/setup.py#L56:
`        'License :: OSI Approved :: GNU General Public License v3 or later (GPLv3+)',`
