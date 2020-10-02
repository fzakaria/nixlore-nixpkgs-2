From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.{sseclient-py,python-nest}: init
Date: Fri, 02 Oct 2020 21:21:24 +0000
Message-ID: <98641.r501453236@nixpkgs.nixlore.dev>
In-Reply-To: <98641@nixpkgs.nixlore.dev>
References: <98641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98641#pullrequestreview-501453236
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I added some remarks, remember that you need to update the home-assistant component packages file through `parse-requirement.py`. That usually happens in a separate commit, since it touches the home-assistant package.
