From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages: switch to official CRAN repository
Date: Tue, 04 Apr 2023 01:05:16 +0000
Message-ID: <224451.c1495197242@nixpkgs.nixlore.dev>
In-Reply-To: <224451@nixpkgs.nixlore.dev>
References: <224451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224451#issuecomment-1495197242
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can I just clarify: are you using the generate-r-packages script to
reproduce a snapshot from a different date, as in from years ago? This
isn't really what it was designed for, and doesn't match up the version
of R.
