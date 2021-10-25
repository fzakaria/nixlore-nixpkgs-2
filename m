From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 106: jitsi-meet-1.0.5307: 1 advisory [7.5]
Date: Mon, 25 Oct 2021 12:38:26 +0000
Message-ID: <138676.c950882390@nixpkgs.nixlore.dev>
In-Reply-To: <138676@nixpkgs.nixlore.dev>
References: <138676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138676#issuecomment-950882390
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happened because there are multiple package names like jitsi-meet and jitsi-meet-prosody. Whitelisting the CVE altogether.
