From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul-template: 0.19.4 -> 0.25.1
Date: Sun, 03 Jan 2021 19:00:03 +0000
Message-ID: <108329.c753661790@nixpkgs.nixlore.dev>
In-Reply-To: <108329@nixpkgs.nixlore.dev>
References: <108329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108329#issuecomment-753661790
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The tests are disabled here because they fail if `vault` is not in `PATH`.

Please add that as a comment or put vault unto checkInputs which would be preferable.
