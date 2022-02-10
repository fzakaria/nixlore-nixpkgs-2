From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Matplotlib Qt backend does not work on Wayland
Date: Thu, 10 Feb 2022 20:22:57 +0000
Message-ID: <158806.c1035463405@nixpkgs.nixlore.dev>
In-Reply-To: <158806@nixpkgs.nixlore.dev>
References: <158806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158806#issuecomment-1035463405
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this a bug with `pyqt5` though? I suppose a reasonable solution would be to patch it to set the variables similarly to how it's done in the bash wrapper.
