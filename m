From: "i077" <i077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build python3Full with matplotlib on nixos-unstable-small
Date: Fri, 26 Feb 2021 17:32:35 +0000
Message-ID: <114477.c786787818@nixpkgs.nixlore.dev>
In-Reply-To: <114477@nixpkgs.nixlore.dev>
References: <114477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114477#issuecomment-786787818
X-GitHub-Login: i077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting 6ab446cf9ed3c18212712e2998b57725f64cae9a and building the same expression results in the same error as #114475.
