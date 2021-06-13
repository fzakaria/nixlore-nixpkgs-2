From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.notify-py: hardcode paths to aplay and notify-send
Date: Sun, 13 Jun 2021 20:40:42 +0000
Message-ID: <126478.c860267400@nixpkgs.nixlore.dev>
In-Reply-To: <126478@nixpkgs.nixlore.dev>
References: <126478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126478#issuecomment-860267400
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest push succeeds and `result/bin/notifypy --title test_title --message test_message --applicationName test_app --soundPath result/lib/python3.8/site-packages/notifypy/example_notification_sound.wav` shows the notification and plays the sound.
