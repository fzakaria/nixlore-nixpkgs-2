From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add support for gnuradio on darwin
Date: Tue, 25 Oct 2022 17:35:45 +0000
Message-ID: <197639.c1290908043@nixpkgs.nixlore.dev>
In-Reply-To: <197639@nixpkgs.nixlore.dev>
References: <197639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197639#issuecomment-1290908043
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to build libiio and libad9361 on darwin (following https://github.com/gqrx-sdr/gqrx/blob/master/.github/workflows/build.yml) and the related features gr-iio and gr-pdu can be enabled.
