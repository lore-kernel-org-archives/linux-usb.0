Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001415;
	b=EaWd5+u6/G1yo4mVkVDFOVTBdB2/mBT43JbwsRjrUS6Wv/8jf6+YNcVF/dRPwXQ6MoF/
	 aWGOpDVwMGd0qIHj2BC0i3mIZs4z2xcAkDQOKnnBuPjtYHbiUvBmfkcHSVYkQJIGTrW61
	 U4y3cvI1HR7nvgHOKogomPVUVqpQWGDOKtecI4S4HJWC6n3682RexQ4fCn+2/Zv7f5JoZ
	 iabdEwKB1Mk4cn31peTnZuqlYUGw9cNGtQxvAeaTIAVB1apNRJ3tIrtFcbAB81X/8pqct
	 4rGCWOlTniC17OhVmVmbWZTnCAXwGN9gVBn8WOBVVemXtDIp1z/tdjJ1vXWHJA+MPDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001415;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+gnemFabxPi+E2F8l9PM8xebHJFgLWfmZ/835Kdgwfk=;
	b=41DwmvDDrQArbLqa60JFRs9218BV42oGqfVLbQ7jnxwOPH+WMZ08AhSrIx1FfQHcB8fu
	 TuvFXVriCr381Yy4wsrvnZfV7qHryO/ltkb8peQEfEWdZyyj0NDMet/HHOuwD6VdC5ler
	 bTqoHj7JcHIf8gF58SSp3iaH8jSHZzkebXCcOZKqYhl8TP0JDrjwGb5jFZVF2+UcT24Mw
	 28Ztae0rdtq94gVX0bF5SlAEa0EJSMVUYnlkJoaZjF5e49A7o9ubcxwORyvOGwNGSTp42
	 QPoXE6CG2pH1J+HIlk0bylCMkPCNuF4rZ8RydF2MDlXu5y9ActSjaGt3QTCg/+ROUBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=heFFrEt5;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 329AD606A31C;
	Mon, 30 Nov 2026 01:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 329AD606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=heFFrEt5
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 1A3AA45861;
	Mon, 30 Nov 2026 12:16:47 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796001407;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+gnemFabxPi+E2F8l9PM8xebHJFgLWfmZ/835Kdgwfk=;
	b=heFFrEt5sLVDEe3O/ddqRWYtkK8YwTGDRWY3Ls9uoP79peSbUAi+cYxkq3jIs7awLji+cO
	MtiA1CYMG5Aul3DIHRy92EHOaAoXTu/EPGWI5r4FsdlUj/uE4igat9PXWWRA9AtFrFODyZ
	ZcEORyb8dm3mi+ydSEGz1R+6b1LZB26ZYE6me6YHc5xp/EV4c3nkhD30MJR443w4C+LILT
	MqWBrf4hPk46G0A6s8MF6d6w/khr6n0OekU41wJM72II70N4A/uanThdNIBj2adTa70Iro
	W7e4FgZD9ces2nWGaVGHVICslog19MgY6HUzoOVno8VGuU5JtYGyrOh7E/Vzxw==
X-GPT-Reason: This email is classified as legitimate personal/professional
	communication. The message content is a technical software patch
	(Linux kernel style) that aligns perfectly with the sender's identity
	(Alastair D'Silva) and the recipient's mailbox (alastair@d-silva.org),
	showing a clear personal/professional relationship. There are
	no phishing indicators, no urgency or scare tactics, no suspicious
	links, and the From/Return-Path domains are consistent with a
	personal/professional domain.
From: Alastair D'Silva <alastair@d-silva.org>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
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
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v2 3/9] usb: ehci-platform: Increase EHCI_MAX_CLKS to 5
Date: Mon, 30 Nov 2026 12:16:17 +1100
Message-ID: <20261130011623.3475209-4-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130011623.3475209-1-alastair@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org>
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

The Allwinner A733 EHCI controllers require 5 clocks (bus EHCI, bus
OHCI, OHCI module, AHB USB SYS, and MBUS MSI-Lite2).

Increase EHCI_MAX_CLKS from 4 to 5 so ehci-platform enables all five
clocks.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 drivers/usb/host/ehci-platform.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/host/ehci-platform.c b/drivers/usb/host/ehci-platform.c
index f61f095cedab..cf40b7b8d1c1 100644
--- a/drivers/usb/host/ehci-platform.c
+++ b/drivers/usb/host/ehci-platform.c
@@ -40,7 +40,7 @@
 #include "ehci.h"
 
 #define DRIVER_DESC "EHCI generic platform driver"
-#define EHCI_MAX_CLKS 4
+#define EHCI_MAX_CLKS 5
 #define hcd_to_ehci_priv(h) ((struct ehci_platform_priv *)hcd_to_ehci(h)->priv)
 
 #define BCM_USB_FIFO_THRESHOLD	0x00800040
-- 
2.53.0

