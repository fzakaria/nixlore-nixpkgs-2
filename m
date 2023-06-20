From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: pin icu to 72, fix timezone issue
Date: Tue, 20 Jun 2023 14:08:04 +0000
Message-ID: <238700.c1598868545@nixpkgs.nixlore.dev>
In-Reply-To: <238700@nixpkgs.nixlore.dev>
References: <238700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238700#issuecomment-1598868545
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the commit message to use the correct attribute and expanded on why this issue happens.

Unfortunately I could not reproduce this locally, but I'm not opposed to pinning to icu72 if it helps users and the issue gets tracked upstream.
