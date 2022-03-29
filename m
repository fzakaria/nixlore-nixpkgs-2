From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] [21.11] python39: 3.9.6 -> 3.9.11; python310: 3.10.0 -> 3.10.3
Date: Tue, 29 Mar 2022 07:27:27 +0000
Message-ID: <164656.c1081512642@nixpkgs.nixlore.dev>
In-Reply-To: <164656@nixpkgs.nixlore.dev>
References: <164656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164656#issuecomment-1081512642
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With which python3 version does pandas fail? Looks like https://github.com/pandas-dev/pandas/issues/44420. I think we can just skip the test (already done I see now).
