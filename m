From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.PyLaTeX: init at 1.4.2
Date: Sun, 04 Dec 2022 17:52:33 +0000
Message-ID: <203093.r1203687966@nixpkgs.nixlore.dev>
In-Reply-To: <203093@nixpkgs.nixlore.dev>
References: <203093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203093#pullrequestreview-1203687966
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please add `pythonImportsCheck` and try to use `pytestCheckHook`, if possible, to run the tests.
