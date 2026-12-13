Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797125499;
	b=trVxArLNiJ44s4mz/Igb2x1Fc1UbpzxMKcQwL6m2KGLpJPxqm6CP0XTg+qEmVie4NtrH
	 ZzyVUpwTKDTo1pOipWWMTgbOkB8T+9zClN1EEz6HY3MmmcHqDrmcb0nk0K32OxorfzStK
	 ZHqKIkQILPO7eqOiNlT6VzbFDmQ9avbIJhcK6wimRhmbhhdOT/Gs+NZWcfpo8Bxs7YwIK
	 1GjNSLY2/K2eqpnvW7pEoUjDYkWccmH/yhfAvhr6pr+HB82Nstt0OwGr/OlzCNc9bqS1r
	 immT4sg2XBw5iB4GxlFaMamPQ+5kEwoWVeC21uAt88kpy7MfA0zs5uEDNj3CnGvyYww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797125499;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=p7Hr1AAIZ6Q9L/FKm5x59TS/0Xs0vA1Wa2MSvN4dTQ8=;
	b=jQP/Mcoz2sJcQEfYNGip4J+luY9H4agzVYIrc6Yb2dunjcLhE8iLk7UXrYem9oO12qra
	 VJOibICTXs7PONhXHL0paFsdT2V5AWnWvFLzTFb/U2uq6GwXgEfMIGbH3tqyYlTgxEl0f
	 oN0ZN04m2Ztt8VQ5H3zT/HVMIM+lDywVW10Bpm/iLixizJcy5D7GHlLj0aMWwtbCcS++V
	 bOqajV9y/PxQxIA2HVPNBRAzEee0fbtve0NOd6X8MJEVe+H00Su6o0TEjT3H7xHAPzdFI
	 hw8ewzzWSpaX8Tx1RIcCSdF7qxr6gI6WTHd/GWaKSw41mwEeYqwWh3J+i21DIp8vSfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=No+5LDRG;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5841606A31A;
	Sun, 13 Dec 2026 01:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5841606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=No+5LDRG
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id DC5754036F;
	Sun, 13 Dec 2026 12:31:27 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797125487;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=p7Hr1AAIZ6Q9L/FKm5x59TS/0Xs0vA1Wa2MSvN4dTQ8=;
	b=No+5LDRGsYz2OAQnYftT4h7cnxfq9QwR09goWjffik9w7mITs0MQMKHuchmgcwCQnFv6Gw
	REBX8kyaVJGIEG2E7AFn6HLYXQdhSAcXVsFNxd3IlHRKuJPBh6V70GQNtxenu9kxEBfmCJ
	oGC8Tinzfjhm9T0W959/bSyCHBEa8ONOQqVPK3faR7VBy5kZw0cXHFKOOL6qi0b2i7JVmO
	Ey9N94oGY8Z390CP10FeL2DKnqRMIpLbNw7EtnKCfRW5dSPQBTk459ydLpAikdqyzej/TT
	XO9/jJ34Ymqi+r8Y5QUFv9859q7nwEUG16e6n40K+/NHEnkfqCldQbXtmxnE8A==
X-GPT-Reason: legitimate_transactional: The email is a technical
	kernel patch submission which perfectly matches the expected behavior
	for a technical/development role. The sender (alastair@d-silva.org)
	is providing a specific technical update regarding USB 2.0 host
	support for the Allwinner A733 SoC, featuring a detailed changelog,
	commit hashes, and links to lore.kernel.org. There are no signs
	of phishing, marketing, or urgency; the content is highly specialized,
	and the link targets (kernel.org) are consistent with the stated
	topic of Linux kernel development.
From: Alastair D'Silva <alastair@d-silva.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v3 0/8] Add Allwinner A733 USB 2.0 host support
Date: Sun, 13 Dec 2026 12:31:19 +1100
Message-ID: <20261213013127.3204917-1-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series adds USB 2.0 host support (EHCI and OHCI) for the Allwinner
A733 (sun60i-a733) SoC and enables USB1 on the Xunlong OrangePi 4 Pro
and Radxa Cubie A7A, A7S, and A7Z. USB 3.0 (DWC3, u2phy, ComboPHY) is
left for a separate series.

Expected result: the A733 USB 2.0 PHY, EHCI, and OHCI host controllers
probe without clk_ignore_unused, enable the USB1 VBUS regulator where
present, and enumerate USB 2.0 devices with full DMA transfers.

Tested on the Xunlong OrangePi 4 Pro with a USB 2.0 hub and a SanDisk
Ultra Fit flash drive (31.9 MiB/s sequential reads via dd, 15/15
ehci1/ohci1 unbind/rebind cycles passing at 480 Mbps, bus-otg gated off,
and mbus-msi-lite2 held by the host controllers). The Radxa Cubie A7A,
A7S, and A7Z board patches are compile- and dtbs_check-tested from their
published schematics.

Changes since v2 (https://lore.kernel.org/r/20261130011623.3475209-1-alastair@d-silva.org):
- Drop the USB PHY binding and sun4i-usb driver patches and rebase onto
  Vinicius Pedrosa's A733 USB PHY v4 series (Rob Herring, Vinicius Pedrosa).
- Replace the generic-ehci/generic-ohci binding changes with dedicated
  allwinner,sun60i-a733-ehci.yaml and allwinner,sun60i-a733-ohci.yaml
  schemas, drop generic-ehci/generic-ohci from the dtsi, and add the A733
  compatibles to ehci-platform and ohci-platform (Rob Herring).
- Rebase onto next-20261209, Enzo Adriano's A733/Cubie v7 series, and
  OrangePi 4 Pro v4.

Changes since v1 (https://lore.kernel.org/r/20261127100808.2292229-1-alastair@d-silva.org):
- Drop the CCU patch marking mbus-msi-lite2 as CLK_IS_CRITICAL and pass
  CLK_MBUS_MSI_LITE2 directly in ehci0/ohci0/ehci1/ohci1 (Daniel Golle).
- Increase EHCI_MAX_CLKS to 5 in ehci-platform (Daniel Golle).
- Enable USB 2.0 host on Radxa Cubie A7A, A7S, and A7Z.

Prerequisites (on top of linux-next next-20261209):
- arm64: dts: allwinner: add A733 and Radxa Cubie A7 support
  https://lore.kernel.org/r/20261203-a733-cubie-a7s-dt-v7-0@gmail.com
- arm64: dts: allwinner: Add Xunlong OrangePi 4 Pro support
  https://lore.kernel.org/r/20261211085430.3084217-1-alastair@d-silva.org
- phy: sun4i-usb: A733 USB PHY binding and OTG bus clock
  https://lore.kernel.org/r/20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com

Alastair D'Silva (8):
  dt-bindings: usb: Add Allwinner A733 EHCI and OHCI
  usb: ehci-platform: Add Allwinner A733 support
  usb: ohci-platform: Add Allwinner A733 support
  arm64: dts: allwinner: sun60i-a733: Add USB 2.0 host nodes
  arm64: dts: allwinner: sun60i-a733-orangepi-4-pro: Enable USB 2.0 host
  arm64: dts: allwinner: sun60i-a733-cubie-a7a: Enable USB 2.0 host
  arm64: dts: allwinner: sun60i-a733-cubie-a7s: Enable USB 2.0 host
  arm64: dts: allwinner: sun60i-a733-cubie-a7z: Enable USB 2.0 host

 .../usb/allwinner,sun60i-a733-ehci.yaml       | 77 +++++++++++++++++
 .../usb/allwinner,sun60i-a733-ohci.yaml       | 72 ++++++++++++++++
 .../dts/allwinner/sun60i-a733-cubie-a7a.dts   | 24 ++++++
 .../dts/allwinner/sun60i-a733-cubie-a7s.dts   | 24 ++++++
 .../dts/allwinner/sun60i-a733-cubie-a7z.dts   | 12 +++
 .../allwinner/sun60i-a733-orangepi-4-pro.dts  | 23 ++++++
 .../arm64/boot/dts/allwinner/sun60i-a733.dtsi | 82 +++++++++++++++++++
 drivers/usb/host/ehci-platform.c              |  3 +-
 drivers/usb/host/ohci-platform.c              |  1 +
 9 files changed, 317 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ehci.yaml
 create mode 100644 Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ohci.yaml


base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
prerequisite-patch-id: 80a1590722e9c90f88ebd4ff32bfd011536ec27f
prerequisite-patch-id: 129550332baee9791b32a09885add2ddd776ee69
prerequisite-patch-id: 6b539b0c08c83ce3a1cf46772e85e6ce35f1e21b
prerequisite-patch-id: 308f6e6258700e6e4bfd2b2073003d1e2485768f
prerequisite-patch-id: ff5cb9843a5ccff53d0b074c7b7bc9b53e08b22e
prerequisite-patch-id: 309a5a3ca5b216915907263dea7024263abf1d1c
prerequisite-patch-id: 9075c62d5a61b61934c4561d9a2514d0ca84e03a
prerequisite-patch-id: 9bfd06e3bbf0cc03659e71165473ff68e7a940d1
prerequisite-patch-id: d9fd75116ce4f0311c1f34d3423305a579460144
prerequisite-patch-id: d140b14b3e7a281653443aaa07efef2c819bb08f
-- 
2.53.0

