From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmd 2.095.1 -> 2.096.1
Date: Fri, 28 May 2021 19:24:26 +0000
Message-ID: <124758.c850624037@nixpkgs.nixlore.dev>
In-Reply-To: <124758@nixpkgs.nixlore.dev>
References: <124758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124758#issuecomment-850624037
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works, but keeping 2.095 around feels rather arbitrary. I rather we make it easier for users to override the hashes so they can use the derivation for any specific version they'd like to pin.
