Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795944493;
	b=qgDAcY2QjfJdN+nOXhcKosVZjQOvwUeG1sjXsx+UUt9EDDYKJH1RAa3Q7tjqOPSDpUhK
	 QOfQq/ua1eZlF+rHmc65qfcEW0Hh+6IJx/BGRfRa13+cg79IxRcMyNctPoY60RPAqIaMk
	 RMv6uroJuGtwjKqYdoZjCvMtZquHnLeX9A4idWrmc9fv3hLPzluilUVOeIHoW6gETjGWt
	 0AFQlmxRJ5h11mE96ljfkwltQHfpkpJbZMjWI7fyq6P6jdhA7VWT8WMBVm2Miekqwa+06
	 eGbHcXQNyOgCMvd0jjCMx9lWout1f5RvCqIEhyZdwy5VBcV0omiPx1PoKLN+toJm83w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944493;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=o7A7X3OTs4jQXGSbB0zMa8yXuETXPlaJVK/U0i0clS8=;
	b=QC+zfQ37LKR/xe3SCKMtwll/Cs+LgAmNtwbxMMIUCRpBziOTzQ1U7ZG+qf0QRmW+fSnN
	 CY2beK0yqvRwev/ddru4KF3w0YD9MPacvYFzypOrDpt/Ror8MgbMxgcA3BD0KE9uexoZm
	 GAsXxiAD5ZO8di+lDEPss01vboUxdel6fzDKw1IVoNufz/93VIOlrTGJmkjokMZqs+55w
	 wqgG/QsJEVlrJPXeK5kOT5XZR4owUcBethgXUfRcDdISNZYSi5y5lbn9jTr9123WAhUHn
	 4uXSqH5W0RJcPZF6ZovE2G13E7HJ/7rEpzpMv7cYvf1JS6+KXvz1xp2ZbJ4KJr85H9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67290606A325
	for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 09:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67290606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48e09aa5264so5513529f8f.2
        for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 01:28:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944492; x=1796549292;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o7A7X3OTs4jQXGSbB0zMa8yXuETXPlaJVK/U0i0clS8=;
        b=jee1yZHUvkurU0Dj81lPkbgtEh8CPE3bD1GVVIla4a6tTKcUhF+JfkaFeXVfkzT9cT
         aKsyz7nj5NErp86T0I0HdfdoLrXzPzfWVG8GErpFQKo4VQ6rpnIDzY27qFDCXGKYG8ne
         Q8Q4Qlr2izMRlmUI2Z7q/D9037Apw5vh4TF+uvqFfMNZn9BjgTYSz269Up8Ks1m79zir
         rRWnOSgQx0HCINzSBSaCCRV2Avns8YysZnVzbdiYUmmXmNxC/8ywfE3lzYl2qh1fdvo7
         0vFKkInBNC1iJM06PyKZy0gb+vSf4oy3XpBjHhAnZNHCWQGTnCQDtH22oGB9b2yZqrLc
         qEFQ==
X-Forwarded-Encrypted: i=1; AL+hErEbafM27QnhRHVUQH2L4C2VWMrRm7+a+1EPsT4kosHbFAg4YuMgAi6mk4Okb/UHY1ye8VJ+jZMkZAY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+U05XDTl+fR52ovwOzR77+MoLabb1Etq1QwCoAl2qAvdljXUKM
	VrTfvyFFwJGtLF1HYwiOA7d2rLgxY1ktxRyERFbQgUpd1sNIO2hlbRlQ
X-Gm-Gg: AZFdTZeeo3b9sA38S1B91zzwKgaKUDofjK7+5e5FHh2Apzd/DnoP0xxEvSl6NJCz69k
	k3945N0PoCnWccQ8OBAd2/RCjhjPeGVVLAQgXVyTCoDh+WqZIbkEwriYilyNM7VclvxIFiZ5Jvb
	EfVh3gwnv13vXy0Mf4aPQPQfL4eOqu0fV4uWbt5nvMoIi/Ywy9N1K8WckgZG9j6poaIE2XoedLO
	eaNon1wthg95xm+FyRghfvL15gakBfEGu2RhHcuVWGhgZXq8jXssmVKD6QR6N0ax3K9tsghto8M
	m0We8oSVp7+9ovtQWBoZ9CH2MHF5Jk0PFqafqqvfTS7jq4jL5v8Vm7BAepri8n6bce0VGqjwcM8
	Y3zz8xnX0h6OSD1Eo0kzs0iChnNh0ewcTZt9gjgH58TE/bC+z83NAtj0zLFZgSYZBtUztwmjDiU
	j710WqQuUn6jGSfQLDcIR3VwoZ0Mcj2+yDtKmA4z6voejlETW3Mv8oO5NTNr9DnV9cM29HfyIOI
	14yGokgq+k/OxEITZplYQWKXWsB6/swRXL3EfPjj3akPWLuQmO+3gBAnAm4H9aQSRn01rk+Kpu+
	Jdw0f70kgXWxqe0+nMOoB2yXss5RjqaizDHRTkXTfIuMyUGJh6N7A7kqF3sCpM19X2xujEtWQS+
	jBN8ibng96rqBB1yl/wv8dZkS
X-Received: by 2002:a05:6000:2990:20b0:4aa:2afc:e63b with SMTP id ffacd0b85a97d-4abb400bb25mr44168695f8f.36.1795944491591;
        Sun, 29 Nov 2026 01:28:11 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm60210765f8f.11.2026.11.29.01.28.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 01:28:11 -0800 (PST)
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
Subject: [PATCH 0/9] Add USB support for the Amlogic T7
Date: Sun, 29 Nov 2026 09:28:01 +0000
Message-ID: <20261129092810.146043-1-tanure@linux.com>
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

The series is based on next-20261127. Patches 1 and 2 build on the S4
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

Tested on the Khadas VIM4, on next-20261127 after warm reboots, and
with the same patches on v7.4-rc4 also after a cold boot:
 - USB 3.0 socket: SuperSpeed, 101-110 MB/s read from a USB 3 flash drive
 - USB 2.0 socket (on-board hub): 44 MB/s read with the same drive
 - USB-C port, host role through a powered hub: flash drive (41 MB/s),
   network adapter (287/343 Mbit/s with iperf3), card reader
 - hot plug; no errors in the log

next-20261127 does not boot on the T7 as is: since 8954a462e433
("firmware: arm: scmi: Add centralized detection of truncated
replies") every SCMI clock fails, because the T7 firmware answers
CLOCK_ATTRIBUTES with 20 bytes instead of 24, and the SD and eMMC
hosts then fail to probe. The tests above ran with that check reduced
to a warning. This is unrelated to the series; reported here:
https://lore.kernel.org/arm-scmi/CAJX_Q+21a1UVE1CCXEGQc4-pdgu_fu32ohxspg5h=Sw7zPdKdQ@mail.gmail.com/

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


base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.56.1

