From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspa, raspa-data: init at 2.0.47
Date: Fri, 12 Aug 2022 02:40:00 +0000
Message-ID: <186127.c1212675146@nixpkgs.nixlore.dev>
In-Reply-To: <186127@nixpkgs.nixlore.dev>
References: <186127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186127#issuecomment-1212675146
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package test `run-examples-basic` seems too heavy. I'll move it out of `passthru.tests`.
