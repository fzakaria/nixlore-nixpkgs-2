From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: Do not lowercase image tag in buildImage
Date: Tue, 01 Jun 2021 08:22:27 +0000
Message-ID: <115491.r672789901@nixpkgs.nixlore.dev>
In-Reply-To: <115491@nixpkgs.nixlore.dev>
References: <115491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115491#pullrequestreview-672789901
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you forgot the bit in `passthru.imageTag` @NasaGeek
