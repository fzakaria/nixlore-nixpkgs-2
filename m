From: "Martchus" <Martchus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp-utilities: 5.10.5 -> 5.11.0
Date: Wed, 04 Aug 2021 09:07:53 +0000
Message-ID: <132615.c892495415@nixpkgs.nixlore.dev>
In-Reply-To: <132615@nixpkgs.nixlore.dev>
References: <132615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132615#issuecomment-892495415
X-GitHub-Login: Martchus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that it is only required to rebuild qtutilities/syncthingtray/tagparser/tageditor if the soname changes (which happens only on a major version bump).
