From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Dissallow underscore in python pkg attribute
Date: Tue, 25 Oct 2022 12:21:03 +0000
Message-ID: <197228.c1290456595@nixpkgs.nixlore.dev>
In-Reply-To: <197228@nixpkgs.nixlore.dev>
References: <197228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197228#issuecomment-1290456595
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suggest to ignore the complicated variants for now and fix everything that is clear. Then we have the majority of the work done and can come up with something for the rest. Also for that to work we would need to disable the new check again.
