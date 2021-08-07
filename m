From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.twisted: 20.3.0 -> 21.7.0
Date: Sat, 07 Aug 2021 02:50:44 +0000
Message-ID: <132900.c894594597@nixpkgs.nixlore.dev>
In-Reply-To: <132900@nixpkgs.nixlore.dev>
References: <132900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132900#issuecomment-894594597
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This breaks `thrift` because that tries to build its own python 2.7 version of twisted, and:

How has an internet-facing apache project not migrated off of python2 after 18months of it being EoL?
