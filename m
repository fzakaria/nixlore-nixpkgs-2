From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.datasette-leaflet: init at 0.2.2
Date: Sun, 17 Apr 2022 18:33:28 +0000
Message-ID: <169025.r943975605@nixpkgs.nixlore.dev>
In-Reply-To: <169025@nixpkgs.nixlore.dev>
References: <169025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169025#pullrequestreview-943975605
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please check if the [tests](https://github.com/simonw/datasette-leaflet/blob/main/setup.py#L32) could be run with `pytestCheckHook`?
