From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] searx: pin flask-babel to 2.0.0
Date: Tue, 19 Sep 2023 14:25:22 +0000
Message-ID: <228078.c1725733872@nixpkgs.nixlore.dev>
In-Reply-To: <228078@nixpkgs.nixlore.dev>
References: <228078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228078#issuecomment-1725733872
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the upstream repo is now archived and notes that Searx is not maintained anymore, I agree. As the NixOS module for Searx already contains some features specific to SearXNG as well, dropping Searx would allow us to simplify the module as well.
