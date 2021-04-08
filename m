From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/appgate-sdp: make package configurable
Date: Thu, 08 Apr 2021 11:52:46 +0000
Message-ID: <118678.c815708008@nixpkgs.nixlore.dev>
In-Reply-To: <118678@nixpkgs.nixlore.dev>
References: <118678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118678#issuecomment-815708008
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse you hit the nail on the head! I didn't realize this, even though I was actually using overlay already. In this particular case it doesn't actually make sense to add package option. Thanks!
