From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: 8.3.2 -> 9.1.1
Date: Tue, 23 Jan 2024 14:59:24 +0000
Message-ID: <255763.c1906232157@nixpkgs.nixlore.dev>
In-Reply-To: <255763@nixpkgs.nixlore.dev>
References: <255763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255763#issuecomment-1906232157
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, the rust rocksdb crate is at 0.21.0 which handles rocksdb 8.1 , so basically this update fails everything.
Until there is a new rust crate release and the upstream projects update, we basically can't merge this PR.
