From: "jacg" <jacg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.pytest-order: init at 0.9.4
Date: Wed, 27 Jan 2021 21:05:15 +0000
Message-ID: <110141.c768576563@nixpkgs.nixlore.dev>
In-Reply-To: <110141@nixpkgs.nixlore.dev>
References: <110141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110141#issuecomment-768576563
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After brief discussion with the maintainer of `pytest-order`, a new release (0.9.4) has been made which includes the tests. I have reverted back to using `fetchPypi` and the tests now pass.
