From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.soundfile: 0.10.3.post1 -> 0.11.0
Date: Tue, 07 Feb 2023 16:18:54 +0000
Message-ID: <215066.c1421044858@nixpkgs.nixlore.dev>
In-Reply-To: <215066@nixpkgs.nixlore.dev>
References: <215066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215066#issuecomment-1421044858
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 215066` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- larynx-train
- python310Packages.elegy
- python310Packages.larynx-train
- tts

  3 packages failed to build:

- python310Packages.pytorch-lightning
- python310Packages.tensorboardx
- python310Packages.trainer

  6 packages built:

- pianotrans
- python310Packages.librosa
- python310Packages.piano-transcription-inference
- python310Packages.soundfile (python310Packages.pysoundfile)
- python310Packages.torchlibrosa
- python311Packages.soundfile (python311Packages.pysoundfile)
