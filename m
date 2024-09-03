From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: espanso-wayland: service start failure
Date: Tue, 03 Sep 2024 18:27:31 +0000
Message-ID: <249364.c2327160339@nixpkgs.nixlore.dev>
In-Reply-To: <249364@nixpkgs.nixlore.dev>
References: <249364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249364#issuecomment-2327160339
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pitkling -- I have espanso running (including  forms and the UI) under KDE Plasma / Wayland using just the `security.wrappers` (copied yours verbatim from https://github.com/NixOS/nixpkgs/pull/328890#issuecomment-2265028930) and running `espanso worker` directly (instead of `espanso daemon` or `launcher`).

Can you try and see if you can confirm?

![image](https://github.com/user-attachments/assets/a9c4ac8f-4238-423c-8616-92ed7e0b49c9)
