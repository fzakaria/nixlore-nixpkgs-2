From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-validity: init at 0.12
Date: Tue, 19 Apr 2022 14:12:23 +0000
Message-ID: <158169.r945786924@nixpkgs.nixlore.dev>
In-Reply-To: <158169@nixpkgs.nixlore.dev>
References: <158169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158169#pullrequestreview-945786924
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested and known to work; We probably might want to make our own custom systemd service to start it up whenever open-fprintd starts but this should probably go in a follow up PR.

Reviewed-by: GovanifY <GovanifY@users.noreply.github.com>
