From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.monosat: disable failing tests
Date: Thu, 12 May 2022 08:58:05 +0000
Message-ID: <172641.r970498970@nixpkgs.nixlore.dev>
In-Reply-To: <172641@nixpkgs.nixlore.dev>
References: <172641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172641#pullrequestreview-970498970
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`pytestCheckHook`, when it works, is generally the best approach.

Reviewed-by: thiagokokada <thiagokokada@users.noreply.github.com>
