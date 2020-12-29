From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.ceph: test bluestore and ceph-volume
Date: Tue, 29 Dec 2020 00:29:12 +0000
Message-ID: <107822.c751904952@nixpkgs.nixlore.dev>
In-Reply-To: <107822@nixpkgs.nixlore.dev>
References: <107822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107822#issuecomment-751904952
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is non-bluestore still a thing? If so, could we keep one non-bluestore node in the cluster?
Yes, it is still very much a thing, even tho the team behind ceph is very much pushing bluestore (which is understandable for many reasons, but of my own experience, they've maybe pushed it a bit too hard at times).
