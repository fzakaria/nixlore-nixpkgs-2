From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Clean up how linux and gcc config is specified
Date: Fri, 22 Jan 2021 22:08:39 +0000
Message-ID: <107214.c765712045@nixpkgs.nixlore.dev>
In-Reply-To: <107214@nixpkgs.nixlore.dev>
References: <107214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107214#issuecomment-765712045
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reverted in 0bc275e63423456d6deb650e146120c39c1e0723

Please target staging to avoid the situation where people need to rebuild several hundred packages on PR reviews to master

EDIT: grammar
