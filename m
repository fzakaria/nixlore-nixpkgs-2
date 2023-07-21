From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foot: 1.14.0 -> 1.15.0
Date: Fri, 21 Jul 2023 14:33:09 +0000
Message-ID: <243976.c1645690215@nixpkgs.nixlore.dev>
In-Reply-To: <243976@nixpkgs.nixlore.dev>
References: <243976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243976#issuecomment-1645690215
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update broke scaling and url selection for me.

Edit:

- URL selection moved to Control+Shift+o (from Control+Shift+u)
- DPI awareness changes are probably related to the scaling issues I see
