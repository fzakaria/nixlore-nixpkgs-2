From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add pname into python-modules/mxnet
Date: Sun, 21 Mar 2021 16:16:45 +0000
Message-ID: <117101.c803613630@nixpkgs.nixlore.dev>
In-Reply-To: <117101@nixpkgs.nixlore.dev>
References: <117101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117101#issuecomment-803613630
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why should this be required? pname + version gets converted into name and we don't have an eval error right now. If you want to use this feature please also do this in this PR.
