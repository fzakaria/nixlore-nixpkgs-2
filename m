From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elmPackages - broken nodejs builds
Date: Thu, 30 Dec 2021 16:47:55 +0000
Message-ID: <152745.c1003104857@nixpkgs.nixlore.dev>
In-Reply-To: <152745@nixpkgs.nixlore.dev>
References: <152745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152745#issuecomment-1003104857
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that commit overrides `nodePackages` to use `nodejs-14_x`; perhaps we can do something similar in `elmPackages`?
