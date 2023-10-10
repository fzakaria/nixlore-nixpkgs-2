From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyopencl is not working. undefined symbol: clSetProgramSpecializationConstant
Date: Tue, 10 Oct 2023 09:34:49 +0000
Message-ID: <116266.c1754821285@nixpkgs.nixlore.dev>
In-Reply-To: <116266@nixpkgs.nixlore.dev>
References: <116266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116266#issuecomment-1754821285
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is sort of fixed now, as it fails at load-time with a complaint that Python 3.8 is not supported.
