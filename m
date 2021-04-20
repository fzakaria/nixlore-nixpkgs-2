From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] openssl: fix bin installation for static builds
Date: Tue, 20 Apr 2021 21:00:27 +0000
Message-ID: <119825.c823597490@nixpkgs.nixlore.dev>
In-Reply-To: <119825@nixpkgs.nixlore.dev>
References: <119825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119825#issuecomment-823597490
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, what about a simple fix without non-static rebuild to master for now? For example I now tested:

Lets not fiddle a while to avoid the stdenv rebuild and just push it to staging.
