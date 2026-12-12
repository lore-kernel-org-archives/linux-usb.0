Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071459;
	b=i5o65Ndd6+FriDS0rbYeM8B7yd8RIv5sO8E+Kt22QvC9qpOZWUa2VyjLtsZsf03vBhYJ
	 J9A0JPucBJLi/nZxxrUe/AazIgdfG48y6uiWOSZTYdO3cmk6MxkSYmtHprWhm3KWUgV5H
	 BUe4bNWXPwueUAOJaXhUxUPv3qlwz/x6nUQJ6Pi72OXX9nGJecyPdUd53ZFmktNxG+qCI
	 UKArrtuGVqFWJlHVUfF9Sc05Twz9EKFip/wBCTfuvV3J67lrTiT73g3zRo5j/rn+jbJII
	 PyIXzLCMm6s20+gK2eQkjBQxh2KVm6LoFgCUiGb/P5sud/hmzhrxsnpYBHM2vol9z5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071459;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=E4ampjZpf0dgjznGu/xo/UlgzhLMrl7fJ7HfOn6RjkA=;
	b=nPVJtsNjWqlRB16SvmQRcPD5BK8jVh+zyWYTmsIF8sX1OweixgS5tLUJ/V7fbGuOeE9j
	 NEM7a/pFdirS5k5Et0kzzw9yU/OWT3AhtYy/ndoeD+Sc6VHLatrbTlTFLqQv0+uRg8heM
	 ht9S0JrccPYM9TxS0NeRw7tYMMTCRW36eaXFH1Ynixn95RStmrDmMeB+F7NaDHvJflsGb
	 xWNXi5/GZ0sgdE22T1680tRxIAOf2grEiIdPmp0Lr2dAbIsRAmMyq2cegL8lR7enzCjxl
	 aDQDUB60Gar4h+bRlP54HjdA/Ha97wiQIMSYktuG83FfoK1qTHki3zgiIrSxET/Y06g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 340F2606A31D
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 10:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 340F2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc36c77d2cso711235e9.2
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 02:30:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071457; x=1797676257;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E4ampjZpf0dgjznGu/xo/UlgzhLMrl7fJ7HfOn6RjkA=;
        b=YvQbr1PMWBIhNzr7L1vzSG/1y1fiu4kCEOYQ+sqSF57Vxb3eo3JwCLarm3DGTSlRHG
         DWCEXvaRrMesAgkzpqtRbTngl8RmBebFXQCi9GOcoBMEqxbcgLTxGo0+fKEQv7KvWQ8V
         oCr2octxhnxZNmpC6yLvbC0opwCwqe5/1e9Eh3OI+eQ3Tn1xB/fHDCGt1Wnrx6gxfGN3
         KqGMahC/QSmAPSZZmY1hMV4tItqiWjyDutN9buSjYaeZUXDsk7xKsuPh9OB7eD/+bmP8
         P7DGLE8grVyMLmPolvQOmyhRCusHvMUq1UnQ8EqAXJ9immJAKhdsAWdKazGT+mk21zdQ
         Iv7w==
X-Forwarded-Encrypted: i=1; AL+hErF/t6Q8Q7+wJGbhwtpM8LugSs4AycI5Ooeqq1PlkbJeoACyPZSrCeYJlyTByQgOtcccv0Z+iTv4Fxs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9aeHWBiYW+uKbrD1gG8H07a+pSv0SZDxcOKfixIbONIy0Hwmp/
	O4dC+kt39oazF6NLzsWOb+5t/ZcTv7WEUy89nRmX7zYgtaBWHef7SCwLH1vy+jNV
X-Gm-Gg: AZFdTZdTH7k5vtbDHD+CLh3iiLzH3FyQsx1oELmLMWb14FGv6EJAbqdKEN8kJ8sJyNB
	6wmq1tnp0amV3/R4xQP8TbZTLEqKeZurTllgZHXWvMUIylA1F3xwJUCFRned9+GAbMV7oE2dcTe
	0mX2VRlvcuanVCAWS4N1pgDuj4T9qFBwpvECPTuR85UShnG8Wpop96Xu9kd77qCROIWd6AA8nGF
	iP1qK+Tpi7T30X9VZ/yfdf7gx2zuHJJg9ZHkddbn4T/rLM/YxtpT375w6tOFf975mGr9v9XA8OQ
	IIrveQ7m06VAmWfvWMBxiF5Dd+5oEAOBSzHF+PVDFprwj4W1DIHSKbGaHjPKgrCbjohtC/sjcoZ
	n7oFMXRQsI4CGXdYRiWMVlFE3/yh2x0Asb8fUaqp8vw26/MkIRHcuHj09VBRz4rT//jPK/w6AQr
	gRH5jjm7RcWRQfRNnWyCiCdho87cZlQGuCR1x7KzTsT0LoCjv3hO/aNI45UdO9lIV0g9KDC1XON
	EPFh4wNfbdOAE8/WaDdkAq/nO1oxeWsrh/R2Uw/FIk5gGDi+p/6ETw5H+8Fjj639TWb7B8jnZRP
	p1DeccqJeUQJnLBvrxO+gdMBiSMDLICsZP0C08BDoOzlJkBAdbv+jhXbfii3YahBa/DuBA6qsME
	zHon9X04+gvYm5orS0KA92FK2UiTTzbDXV5dFvUQfpgsx/g==
X-Received: by 2002:a05:600c:468a:b0:4bc:2553:87af with SMTP id 5b1f17b1804b1-4bc34d7e6cbmr23235575e9.33.1797071457309;
        Sat, 12 Dec 2026 02:30:57 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.30.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:30:56 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/9] Add USB support for the Amlogic T7
Date: Sat, 12 Dec 2026 10:30:46 +0000
Message-ID: <20261212103055.170862-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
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

The Amlogic T7 (A311D2) has the G12A USB 2 PHY, the G12A USB3 + PCIe
combo PHY, and two Corigine dual-role USB controllers. In the host role
each controller is a plain xHCI. This series adds the host role for both
controllers, both USB 2 PHYs and the USB 3 lane of the combo PHY, and
enables the three USB ports of the Khadas VIM4.

Patches by tree:
 - phy: 1, 2 (USB 2 PHY), 7, 8 (USB3 + PCIe combo PHY)
 - usb: 3, 4 (controller binding, xhci-plat)
 - amlogic: 5, 6, 9 (device tree)

The series is based on next-20261208. Patches 1 and 2 build on the S4
support in the phy tree ("phy: amlogic: meson-g12a-usb2: add S4
support"); the T7 PHY is close to the S4 one. Patch 6 only has context
from the VIM4 thermal changes in the amlogic tree.

Notes for review:
 - Each USB 2 port has a small block of control registers (power-on
   reset, host mode, PHY ready) at 0xfe03a000 + 0x20 * port. The vendor
   driver handles them in its PHY driver, and so does this series: they
   are the second register range of each USB 2 PHY node. The USB 3
   registers of the same block (0xfe03a080) are the second range of the
   combo PHY node. No range is shared between nodes.
 - The controllers can also be USB devices. Mainline has no driver for
   the Corigine device controller, so only the host role is supported.
   The binding already includes usb-drd.yaml and the board sets
   dr_mode = "host", so device mode can be added later without changing
   existing device trees.
 - The controllers report 64-bit addressing but use only the lower 32
   bits (patch 4, XHCI_NO_64BIT_SUPPORT, as on R-Car).
 - A warm reboot left the USB 2 PHY stuck; a reset pulse does not clear
   it, holding the reset does (patch 2). The combo PHY gets the same
   treatment (patch 8).
 - Patch 8 sets bits 18:17 of combo PHY register 0x18 to 2, as the
   vendor driver does. Neither the vendor code nor the datasheet names
   this field.

Tested on the Khadas VIM4: on next-20261130 without clk_ignore_unused,
also after unbinding and binding the host controller; on next-20261127
after warm reboots; and on v7.4-rc4 after a cold boot:
 - USB 3.0 socket: SuperSpeed, 99-110 MB/s read from a USB 3 flash drive
 - USB 2.0 socket (on-board hub): 44 MB/s read with the same drive
 - USB-C port, host role through a powered hub: flash drive (41 MB/s),
   network adapter (287/343 Mbit/s with iperf3), card reader
 - hot plug; no errors in the log

Changes since v1:
 - patch 3: clocks before interrupts, and power-domains right after
   interrupts, in properties, required and the example (Rob, Sashiko)
 - patch 5: the controller node properties follow the same order
 - Reviewed-by from Rob on patches 1, 3 and 7
 - rebased on next-20261208

v1: https://lore.kernel.org/all/20261129092810.146043-1-tanure@linux.com/

Lucas Tanure (9):
  dt-bindings: phy: amlogic,g12a-usb2-phy: add the T7 compatible
  phy: amlogic: phy-meson-g12a-usb2: add T7 support
  dt-bindings: usb: add the Amlogic T7 USB controller
  usb: host: xhci-plat: add Amlogic T7 support
  arm64: dts: amlogic: t7: add the USB controllers
  arm64: dts: amlogic: khadas-vim4: enable the USB ports
  dt-bindings: phy: amlogic,g12a-usb3-pcie-phy: add the T7 compatible
  phy: amlogic: phy-meson-g12a-usb3-pcie: add T7 support
  arm64: dts: amlogic: t7: add the USB3 PHY

 .../bindings/phy/amlogic,g12a-usb2-phy.yaml   |  53 ++++++---
 .../phy/amlogic,g12a-usb3-pcie-phy.yaml       |  46 +++++++-
 .../bindings/usb/amlogic,t7-usb.yaml          |  78 +++++++++++++
 .../amlogic/amlogic-t7-a311d2-khadas-vim4.dts |  14 +++
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi   |  63 ++++++++++
 drivers/phy/amlogic/phy-meson-g12a-usb2.c     |  95 +++++++++++++--
 .../phy/amlogic/phy-meson-g12a-usb3-pcie.c    | 108 +++++++++++++++++-
 drivers/usb/host/xhci-plat.c                  |   7 ++
 8 files changed, 432 insertions(+), 32 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml


base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
-- 
2.56.1

