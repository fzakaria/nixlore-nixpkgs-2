From: "DianaOlympos" <DianaOlympos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] elixir_1_6: remove
Date: Thu, 19 Nov 2020 15:35:10 +0000
Message-ID: <103971.c730455004@nixpkgs.nixlore.dev>
In-Reply-To: <103971@nixpkgs.nixlore.dev>
References: <103971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103971#issuecomment-730455004
X-GitHub-Login: DianaOlympos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl probably but that is going to be painful. Also it mean that elixir 1.6 will not work on otp 23 and fail to compile, while we _do_ ship otp 23 in 20.09. So that would still be a problem
