From: "jacg" <jacg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtual-ans: init at 3.0.2c
Date: Tue, 16 Jun 2020 17:03:59 +0000
Message-ID: <90624.c644892396@nixpkgs.nixlore.dev>
In-Reply-To: <90624@nixpkgs.nixlore.dev>
References: <90624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90624#issuecomment-644892396
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The checks appear to fail because they are running on `arm`. This package does not support `arm`. I have no idea how to proceed.
