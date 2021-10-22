From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] pythonPackages: removes Python2 broken packages
Date: Fri, 22 Oct 2021 13:07:36 +0000
Message-ID: <141794.c949615260@nixpkgs.nixlore.dev>
In-Reply-To: <141794@nixpkgs.nixlore.dev>
References: <141794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141794#issuecomment-949615260
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please don't remove displaycal. It works fine and I need it to color calibrate my display.

@peti I have restored `displaycal`, `wxPython_3`, `pillow`.

This ideally should be solved on upstream. If this application is important to you, consider fixing it on upstream. (Forking, crowdsourcing, etc.)
