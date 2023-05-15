From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkd-notify: init at unstable-2022-11-29
Date: Mon, 15 May 2023 10:19:58 +0000
Message-ID: <229222.r1426236893@nixpkgs.nixlore.dev>
In-Reply-To: <229222@nixpkgs.nixlore.dev>
References: <229222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229222#pullrequestreview-1426236893
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please, limit the build to linux systems only since there is no networkd on darwin. The rest looks good
