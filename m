From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: 3.24.23 -> 3.24.24
Date: Fri, 18 Dec 2020 07:28:09 +0000
Message-ID: <107037.c747920143@nixpkgs.nixlore.dev>
In-Reply-To: <107037@nixpkgs.nixlore.dev>
References: <107037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107037#issuecomment-747920143
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also fixes copying into clipboard links via context menu and from address bar, that went broken with `Firefox 83.0` on `sway`. https://bugzilla.mozilla.org/show_bug.cgi?id=1631061#c31
