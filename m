From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curv: init at 0.5
Date: Wed, 15 Mar 2023 05:03:31 +0000
Message-ID: <215119.c1469340946@nixpkgs.nixlore.dev>
In-Reply-To: <215119@nixpkgs.nixlore.dev>
References: <215119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215119#issuecomment-1469340946
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff LGTM, you may wish to order the attributes according to https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/attribute-ordering.md. And the build is failing on darwin, looks like some missing dependency?
