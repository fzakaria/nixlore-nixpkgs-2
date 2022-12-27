From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless-ngx: fix module 1.10.2
Date: Tue, 27 Dec 2022 16:02:22 +0000
Message-ID: <207754.c1366010531@nixpkgs.nixlore.dev>
In-Reply-To: <207754@nixpkgs.nixlore.dev>
References: <207754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207754#issuecomment-1366010531
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`master` fails as well after 20 minutes… So as the test doesn't seem to block advancing the channels (we probably wouldn't have this problem if it would), we could as well remove it…
