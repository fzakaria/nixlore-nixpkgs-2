From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: run ExecStartPost as an unprivileged user
Date: Fri, 14 Aug 2020 21:04:35 +0000
Message-ID: <95294.r467874171@nixpkgs.nixlore.dev>
In-Reply-To: <95294@nixpkgs.nixlore.dev>
References: <95294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95294#pullrequestreview-467874171
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. Can't really test this against a live-system though since I don't have a postgresql instance anymore that is old enough to be owned by root :)
