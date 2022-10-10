From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] elk6: remove
Date: Mon, 10 Oct 2022 04:23:38 +0000
Message-ID: <194420.c1272771055@nixpkgs.nixlore.dev>
In-Reply-To: <194420@nixpkgs.nixlore.dev>
References: <194420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194420#issuecomment-1272771055
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dpausp I've been looking at upgrading graylog in nixpkgs to 4.3 because of CVE-2021-37759 [9.8] and CVE-2021-37760 [9.8].

Maybe it's worth keeping it around but marked insecure?
