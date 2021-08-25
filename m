From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: start systemd service after database
Date: Wed, 25 Aug 2021 10:17:37 +0000
Message-ID: <135570.c905370647@nixpkgs.nixlore.dev>
In-Reply-To: <135570@nixpkgs.nixlore.dev>
References: <135570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135570#issuecomment-905370647
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good to me.
I'm running grafana on production but never saw the failure because postgres was already started when I enabled grafana.
I'm leaving it one more day open if anybody wants to check.
