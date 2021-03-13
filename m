From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] evolution-data-server: enable phone number support
Date: Sat, 13 Mar 2021 22:47:07 +0000
Message-ID: <115123.r611643832@nixpkgs.nixlore.dev>
In-Reply-To: <115123@nixpkgs.nixlore.dev>
References: <115123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115123#pullrequestreview-611643832
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Ideally, we would have `mesonTestPhase` that could be tweaked using `mesonTestFlags` (cannot find the issue now) but until then, this is fine.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
