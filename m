From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspa, raspa-data: init at 2.0.47
Date: Wed, 17 Aug 2022 13:21:05 +0000
Message-ID: <186127.c1218002694@nixpkgs.nixlore.dev>
In-Reply-To: <186127@nixpkgs.nixlore.dev>
References: <186127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186127#issuecomment-1218002694
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split out raspa-data and set `strictDeps = true` for `raspa` to prepare for the successive Python binding packaging.
