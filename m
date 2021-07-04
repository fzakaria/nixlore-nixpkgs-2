From: "jjthiessen" <jjthiessen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry pi4B: can't boot on usb+gpt with 4TB drive (all ok on 8G usbkey)
Date: Sun, 04 Jul 2021 05:25:46 +0000
Message-ID: <114157.c873524827@nixpkgs.nixlore.dev>
In-Reply-To: <114157@nixpkgs.nixlore.dev>
References: <114157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114157#issuecomment-873524827
X-GitHub-Login: jjthiessen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I already commented on a related issue (https://github.com/NixOS/nixpkgs/issues/127814#issuecomment-873523810), as the errors that I am getting from U-Boot are the same as in the other issue (including the reported signature that, AFAICT, mysteriously doesn't appear in the partition table); however, my setup is more similar to yours (I'm trying to boot from a single 5TB USB drive).
