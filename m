From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Roc Toolkit
Date: Wed, 07 Jul 2021 19:13:40 +0000
Message-ID: <129567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129567
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
Roc is a toolkit for real-time audio streaming over the network.

Basically, Roc is a network transport, highly specialized for the real-time streaming use case. The user writes the stream to the one end and reads it from another end, and Roc deals with all the complexity of the task of delivering data in time and with no loss. Encoding, decoding, adjusting rates, restoring losses -- all these are performed transparently under the hood.

The project is conceived as a swiss army knife for real-time streaming. It is designed to support a variety of network protocols, encodings, FEC schemes, and related features. The user can build custom configurations dedicated for specific use cases and choose an appropriate compromise between the quality, robustness, bandwidth, and compatibility issues.[1]

**Metadata**

* homepage URL: https://awesomeopensource.com/project/roc-streaming/roc-toolkit
* source URL: https://github.com/roc-streaming/roc-toolkit
* license: MPL-2.0
* platforms: any?

[1]: https://roc-streaming.org/toolkit/docs/about_project/overview.html

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129567
