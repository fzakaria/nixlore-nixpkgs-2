From: "sburris0" <sburris0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xournalpp crashes complaining on missing icons
Date: Fri, 10 Feb 2023 03:19:22 +0000
Message-ID: <163107.c1425120808@nixpkgs.nixlore.dev>
In-Reply-To: <163107@nixpkgs.nixlore.dev>
References: <163107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163107#issuecomment-1425120808
X-GitHub-Login: sburris0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be fixed in upcoming xournalpp releases.
- They switch away from some of the icons mentioned: https://github.com/xournalpp/xournalpp/pull/4544
- May be related to gtk bug fixed upstream https://gitlab.gnome.org/GNOME/gtk/-/issues/4754
