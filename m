From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tts: migrate to torch source builds; torchaudio: init at 0.13.0
Date: Sun, 27 Nov 2022 12:57:34 +0000
Message-ID: <203136.c1328241300@nixpkgs.nixlore.dev>
In-Reply-To: <203136@nixpkgs.nixlore.dev>
References: <203136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203136#issuecomment-1328241300
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we need a patched kaldi build. https://github.com/pytorch/audio/tree/main/third_party/kaldi
