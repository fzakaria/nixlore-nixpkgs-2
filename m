From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ddclient: support using forward & backward slash in password
Date: Fri, 03 Dec 2021 11:29:03 +0000
Message-ID: <148417.c985443871@nixpkgs.nixlore.dev>
In-Reply-To: <148417@nixpkgs.nixlore.dev>
References: <148417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148417#issuecomment-985443871
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't fully tested this yet, but I think `/` is the only character that needs escaping.
