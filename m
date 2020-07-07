From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.BeanstalkClient: init at 1.07
Date: Tue, 07 Jul 2020 18:00:03 +0000
Message-ID: <92606.r444127100@nixpkgs.nixlore.dev>
In-Reply-To: <92606@nixpkgs.nixlore.dev>
References: <92606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92606#pullrequestreview-444127100
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me.

However: `YAMLSyck` fails to build on darwin. Fixed in https://github.com/NixOS/nixpkgs/pull/92613

Reviewed-by: stigtsp <stigtsp@users.noreply.github.com>
