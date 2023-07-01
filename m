From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] texlive.combine: expose licensing information of combined packages [v2]
Date: Sat, 01 Jul 2023 09:35:46 +0000
Message-ID: <238739.r1508483564@nixpkgs.nixlore.dev>
In-Reply-To: <238739@nixpkgs.nixlore.dev>
References: <238739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238739#pullrequestreview-1508483564
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

LGTM but see suggestions. Could you please add a line to UPGRADING requesting to run the tests? We should document that the way to update licenses it to run the test, and on failure copy paste the error message.
