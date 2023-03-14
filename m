From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qFlipper can't connect to the device
Date: Tue, 14 Mar 2023 10:51:57 +0000
Message-ID: <221144.c1467862665@nixpkgs.nixlore.dev>
In-Reply-To: <221144@nixpkgs.nixlore.dev>
References: <221144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221144#issuecomment-1467862665
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still the same. lsusb:
```
Bus 004 Device 001: ID 1d6b:0003 Linux Foundation 3.0 root hub
Bus 001 Device 001: ID 1d6b:0002 Linux Foundation 2.0 root hub
Bus 003 Device 001: ID 1d6b:0003 Linux Foundation 3.0 root hub
Bus 002 Device 004: ID 06cb:00bd Synaptics, Inc. Prometheus MIS Touch Fingerprint Reader
Bus 002 Device 003: ID 04f2:b724 Chicony Electronics Co., Ltd Integrated Camera
Bus 002 Device 006: ID 0483:5740 STMicroelectronics Virtual COM Port
Bus 002 Device 005: ID 8087:0026 Intel Corp. AX201 Bluetooth
Bus 002 Device 002: ID 058f:9540 Alcor Micro Corp. AU9540 Smartcard Reader
Bus 002 Device 001: ID 1d6b:0002 Linux Foundation 2.0 root hub
```
