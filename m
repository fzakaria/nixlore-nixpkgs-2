From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.jurigged: init at 0.4.1
Date: Thu, 27 Jan 2022 12:15:48 +0000
Message-ID: <156598.r864779606@nixpkgs.nixlore.dev>
In-Reply-To: <156598@nixpkgs.nixlore.dev>
References: <156598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156598#pullrequestreview-864779606
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The comments on `codefind` may apply for the modules as well.

Could you please check if `pytestCheckHook` could be used for the tests? Would make it easier to disable failing tests in the future.
