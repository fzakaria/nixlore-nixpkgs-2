From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update-python-libraries should use PyPI for determining latest versions
Date: Sun, 07 May 2023 05:39:08 +0000
Message-ID: <230424.c1537296211@nixpkgs.nixlore.dev>
In-Reply-To: <230424@nixpkgs.nixlore.dev>
References: <230424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230424#issuecomment-1537296211
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree somewhat. There are reasons why we also fetch from GitHub, and that often is because the sdist misses tests. In those cases having an issue opened might be more fruitful. At the same time, when going there one might as well use repology?
