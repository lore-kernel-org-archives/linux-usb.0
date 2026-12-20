Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797805998;
	b=ZF+YNYQIqYc8oiHvFgPnTW35saBtJxTqqS2nPnsFWNp7gekPvLrw6eCJSPPt38zctpf0
	 399OcOnrSulgNGKfg2VNHgDijBj/K1RKAzM9jgyVeXOop9hcpjTzpZ5XvgDR4zWagODf8
	 A4z//sjmeg9BFdg5m64rdJspNiymkRU4VZRrDVLwZkV4c080CllViACLigpDV0zQRwf4h
	 K5bOsQUillhIv4UCKZyLAtl4atMhMUdm8lS6oRhVWBOW5nVbxLvpbbjzdWdz0xI2ejBYJ
	 p2uc8xuq4n8xEDq9t6dD7xP1UseVIiI8Y4wnAyoPT5s0KRVP11iWqCfxiAXjvQ7nX5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797805998;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=40BjteCBIwDQkEIKEedM0jLdtbxeF8ZKWrYODWyD6k4=;
	b=fvSJ4GcG5Po2rKJfVOtus+fWqiCEI2SVKGdWmURpaXieEKn+yzdEJ9kNkWUJrw4/ZqXq
	 CtGGb9aUVL0/wdKlUVq9n7zvl7ohjI4yDy5K4Thp6WWk30K+jDnmHXwL5+xnXp8Jsqgfd
	 OnsSmTm2zwBEj8jWOGYLH4XZ8KRhYHmV2qtUxImyAr+bAn5Z3JmXusSXAFKO6Aersp4O4
	 DyiPFIbB47Xcl1uAyIvQXstOhcj7WTHCXfazoPDXkbs+WKoFvkbuqI5Nk5Mx9HGi517fJ
	 FABRnVDSw42x7zrX65KCU5vcumdyEULAV4IsTU2X1Dg2JC8nrHjiuZ6ctbX/ss9wrQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b="0SEg/FX2";
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FD91606A32F;
	Sun, 20 Dec 2026 22:33:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FD91606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=0SEg/FX2
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 27E5E4467B;
	Mon, 21 Dec 2026 09:33:08 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797805988;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=40BjteCBIwDQkEIKEedM0jLdtbxeF8ZKWrYODWyD6k4=;
	b=0SEg/FX2cOuEDeTPGv5TRKIbDIRopXdK6UvSE9QUgow01jsIsp8Ea/J245tMtXnZMCdkt+
	fRKNmXENwiQ43VfI8Sn6ZzrJhSp8/rM/wrw7iG94jq+DiCmAHX/ME77YkSfWpEIlObO2RI
	1PFP9TzEhgO0kUNEaYqt6JnTCF7xhr194eaDyTIs07vBTql+bx1ZAqS/vETSO2JglwmqMh
	c/YWRiYfBpcpv1AzuUbT6/uT2/YCBm3NsNBJpo3dnsdKRl+Vsi888Pda6TYI/2uI932W33
	aecX5QRCzFQopPaxDjOmdpBAdsMOvvrbR2GJp3lxTAuufyaAsflErqks968srg==
X-GPT-Reason: Legitimate technical email — an Linux kernel patch
	series message ("[PATCH v4 2/8] usb: ehci-platform: Add Allwinner A733 support")
	sent by Alastair D'Silva <alastair@d-silva.org>, who is also the
	owner of the recipient address, so a self-addressed or mailing-list-style
	patch submission to a d-silva.org mailbox is entirely plausible.
	The body is a plain technical description ("Match the standalone allwinner,sun60i-a733-ehci compatible in ehci-platform so the Allwinner A733 EHCI controllers bind to this driver")
	with a Signed-off-by line matching the From header, showing no
	brand impersonation. No URLs at all were found, so there are no
	link-target mismatches, no shorteners, and no credential/payment/verification
	requests; there is likewise no urgency, countdown or scare-tactic
	language typical of marketing or phishing. SPF/DKIM/DMARC results
	are not shown, and no Reply-To mismatch or Return-Path anomaly
	is evident, so there is no supporting evidence pushing this toward
	spam.
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Vinicius Eduardo Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	=?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>,
	Arnd Bergmann <arnd@arndb.de>,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v4 2/8] usb: ehci-platform: Add Allwinner A733 support
Date: Mon, 21 Dec 2026 09:32:48 +1100
Message-ID: <20261220223254.3478569-3-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220223254.3478569-1-alastair@d-silva.org>
References: <20261220223254.3478569-1-alastair@d-silva.org>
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

Match the standalone allwinner,sun60i-a733-ehci compatible in
ehci-platform so the Allwinner A733 EHCI controllers bind to this
driver.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 drivers/usb/host/ehci-platform.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/host/ehci-platform.c b/drivers/usb/host/ehci-platform.c
index b749de080a1a..5582369d9b20 100644
--- a/drivers/usb/host/ehci-platform.c
+++ b/drivers/usb/host/ehci-platform.c
@@ -509,6 +509,7 @@ static int __maybe_unused ehci_platform_resume(struct device *dev)
 }
 
 static const struct of_device_id vt8500_ehci_ids[] = {
+	{ .compatible = "allwinner,sun60i-a733-ehci", },
 	{ .compatible = "via,vt8500-ehci", },
 	{ .compatible = "wm,prizm-ehci", },
 	{ .compatible = "generic-ehci", },
-- 
2.53.0

