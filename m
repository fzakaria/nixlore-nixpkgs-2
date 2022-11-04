From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchCrate: rewrite in terms of fetchzip
Date: Fri, 04 Nov 2022 20:09:04 +0000
Message-ID: <199371.c1304134711@nixpkgs.nixlore.dev>
In-Reply-To: <199371@nixpkgs.nixlore.dev>
References: <199371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199371#issuecomment-1304134711
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not extensively tested this
I tested with several packages that use fetchCrate and sha256 didn't change for any of them
