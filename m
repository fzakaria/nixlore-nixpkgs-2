From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] kdeApplications: 20.04.3 -> 20.08.0
Date: Mon, 24 Aug 2020 00:30:52 +0000
Message-ID: <95893.c678847644@nixpkgs.nixlore.dev>
In-Reply-To: <95893@nixpkgs.nixlore.dev>
References: <95893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95893#issuecomment-678847644
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Calligra is working again. The following packages do not:

`drawpile drawpile-server-headless i-score k9copy libsForQt5.libqtav libsForQt512.khotkeys libsForQt512.kpmcore virt-manager-qt zanshin`

Unless anybody feels super strongly about these, I'll merge this so we get it in for 20.08.
