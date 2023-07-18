From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.altair: 4.2.2 -> 5.0.1
Date: Tue, 18 Jul 2023 13:09:37 +0000
Message-ID: <237915.c1640201290@nixpkgs.nixlore.dev>
In-Reply-To: <237915@nixpkgs.nixlore.dev>
References: <237915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237915#issuecomment-1640201290
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something is wrong here.
streamlit should call python310Packages.numpy, not python311.
