From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: pid1 crash fix
Date: Tue, 14 Dec 2021 15:22:58 +0000
Message-ID: <147354.c993653091@nixpkgs.nixlore.dev>
In-Reply-To: <147354@nixpkgs.nixlore.dev>
References: <147354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147354#issuecomment-993653091
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @flokli I see this is in systemd-stable, but not yet in a release. Do you think it's sufficient to wait for another stable v249 or should we merge this?

Upstream wanted to wait for some other patches, but I haven't seen anything more getting cherry-picked. I poked them for the tag in https://github.com/systemd/systemd/pull/21498#issuecomment-993652492.
