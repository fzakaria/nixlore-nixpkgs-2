From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] kodi: addon updates
Date: Fri, 02 Dec 2022 09:09:33 +0000
Message-ID: <201836.r1202182615@nixpkgs.nixlore.dev>
In-Reply-To: <201836@nixpkgs.nixlore.dev>
References: <201836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201836#pullrequestreview-1202182615
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that `vfs-sftp` and the `jellyfin` addons work as expected with my setup. Thanks a lot for taking care of the updates!

Funny thing, the jellyfin addon reports version `0.7.8+py3` instead of `0.7.9` because of a mishap upstream. It was fixed in version `0.7.10`
