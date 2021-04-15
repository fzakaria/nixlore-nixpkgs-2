From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tts: 0.0.9 -> 0.0.11
Date: Thu, 15 Apr 2021 02:04:13 +0000
Message-ID: <119501.c819981021@nixpkgs.nixlore.dev>
In-Reply-To: <119501@nixpkgs.nixlore.dev>
References: <119501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119501#issuecomment-819981021
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it fixed by passing the tests directory explicitly to pytest.
