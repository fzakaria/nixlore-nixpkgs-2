From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden: 2022.8.1 -> 2022.10.0
Date: Tue, 11 Oct 2022 21:06:15 +0000
Message-ID: <190951.c1275275850@nixpkgs.nixlore.dev>
In-Reply-To: <190951@nixpkgs.nixlore.dev>
References: <190951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190951#issuecomment-1275275850
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This leads to the `.desktop` file containing `Exec=/opt/Bitwarden/bitwarden %U`, which is probably wrong
