From: "armijnhemel" <armijnhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] EasyOCR: init at 1.6.2
Date: Sat, 26 Nov 2022 18:22:34 +0000
Message-ID: <196693.c1328092644@nixpkgs.nixlore.dev>
In-Reply-To: <196693@nixpkgs.nixlore.dev>
References: <196693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196693#issuecomment-1328092644
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why do we need this in pythonPackages? Is this being used as a depdendency?

It is a Python library for OCRing, so it makes sense to go into pythonPackages.
