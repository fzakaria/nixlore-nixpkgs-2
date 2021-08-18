From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] openstackclient: init at 1.5
Date: Wed, 18 Aug 2021 00:07:03 +0000
Message-ID: <134282.c900711427@nixpkgs.nixlore.dev>
In-Reply-To: <134282@nixpkgs.nixlore.dev>
References: <134282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134282#issuecomment-900711427
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had to disable checks on `openstacksdk` as I couldn't get a small handful of tests to run consistently. I also renamed some packages to match their pypi names and added `openstackFull`.
