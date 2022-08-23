From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: create missing static gzip and brotli files
Date: Tue, 23 Aug 2022 05:20:30 +0000
Message-ID: <187936.c1223558908@nixpkgs.nixlore.dev>
In-Reply-To: <187936@nixpkgs.nixlore.dev>
References: <187936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187936#issuecomment-1223558908
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You should pass `-n` as well to gzip so it avoids writing the timestamp and the output files are reproducible.

Thanks, update PR.
