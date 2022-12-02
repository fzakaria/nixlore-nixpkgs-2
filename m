From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-vaapi-driver: 0.0.7 > unstable-2022-12-01
Date: Fri, 02 Dec 2022 13:22:18 +0000
Message-ID: <204104.c1335230999@nixpkgs.nixlore.dev>
In-Reply-To: <204104@nixpkgs.nixlore.dev>
References: <204104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204104#issuecomment-1335230999
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should also be backported to `22.11`, since crashes can happen if the `nvidia_x11_beta` driver is used.
