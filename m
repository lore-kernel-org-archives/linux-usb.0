Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071465;
	b=YuPlBwlof11OoZUuozx5stVYvf8DCGZ8kIKbpkKw6JNOKi6pNtnR76u4maUtXcjrM2LY
	 McLbIRyWDOaWwN2PXx3KBik5qVV2Aezy45LN9wO8eEyRFKlOAwfMRbEDHmJiGGVW/ph9e
	 8QH6v8L3Ukz7HHvmS2RLBNFHyvmiZDTcnFsxFGDjeKlqUQpkjOUI68BDdqghTRzjLl310
	 ky875cTNgZTumBFoQ7SBUIbAWOCKnStV72W4MrQO2+SYxrit6GoGGMCjpa8JiOMvME6zK
	 NlCrdo5VvIYTO95bfocKOLJxx7EeWI5qSU/odCm8ppBmzL/n8fMcHTalAVOSUQDeAeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071465;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M7qxPzVu1zrp/2sspyTESo+rNeCNs30Yg9jUYVOzt3U=;
	b=ag5mPWRoGuWbFDzBFOezutY6t0HENhp10cWcxHtnEC1gMEujPFjwjmekJlUguwLuB1GP
	 Fcuyhk7AfniDyL71mNDP6kL2/PvJt+b3zk1n7EuSi357E9M+kHK6+5viLoNNo8M5zCCGY
	 r52dsm0+wyrgbt+f3OaSFRVhExUpFdFjzO5VGV2o2LI4wvpSd/Wcgkk1L+gcxjc8/Wmdy
	 aBQkXhDrHhZ3DLkA6LB0ltwD/INxLCsFZpSpyx3ZESWVKiS2pOieOyQv2SQLoj2jI9goG
	 YFmrkLAgQxfoiLGTWXH3Kw00ZRNEWA3JSvIvIg1wSJ5I5tT0ETM1i9GzqwK+a19U3qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA82F60A2608
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 10:31:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA82F60A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so13400735e9.0
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 02:31:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071463; x=1797676263;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M7qxPzVu1zrp/2sspyTESo+rNeCNs30Yg9jUYVOzt3U=;
        b=PANwYpuPBKSYfxJaUH0BvRIj+cLV79VrZxKEUMoEu2WlCOb1XYehugfJ10ToMYOIzc
         JpuT9EnJa0NAolwTESUE87qeLzDSIAjiwZ11+pchaIJg5x3/YqO35Hy9EtNNPfAjLuhx
         xA040XqyYVlySN/+1rX8HIGvoQnOaz+LJMyy0kHnpHkNkIaOedGaIpttkFzdWR1GbIYN
         0ZFRBaA7Rpd8zJEGSZ8ba7QSZ58T0G2pILyW6jCIwzaRQzcr1MJmkPI8vSg1A53GyNLk
         Ko1nd+NdqmfF/mWhm8HYODRUX7jskPMFJ19YMBICt3tVquTXOJSMobLgJv8zrWk4bMSJ
         xNDA==
X-Forwarded-Encrypted: i=1; AL+hErGUo1fYYAUowkkgQZa32fupayAN/67GqU5K/z+ZWmNgxN5OyqJgI457zcWSeXuV/gW996Zp5HnGbic=@vger.kernel.org
X-Gm-Message-State: APuU4Z8dCDtu2m1C4giDiV7sQ7fO2Zl3/xX3vHXA2YYvCZn3kM/LJmMx
	Yn/jIMhsCoo3iz9IczMZpPi9c70SXeAvzZjYo2VouOxlhoAODhv5TV75
X-Gm-Gg: AZFdTZf7jSNhO7IO1KajqekS3JMcPXhRQJQr8wpoOlsbv3VazAgoChmNNEjTNMjFbgf
	vWRsZrkFdwx88ZC5nDQGiwA7P7VnXqONZWJ4FwResx7OIbt+5zjZGy6lt/WTHPtC78EPrrkqVK8
	2v31DL/LGKkDebJ7PAZTkkYSRFxBierT/4mhVq5JKaGb9oVm4pzY4bsirwqKZbk1ENmepXRYRKw
	fmCVt6p7IQpdOSK54A6zWGTr9eDxH6SdDRzrlmn+WAdO1FrjMhPQA9tbcN6Tarmd88zLsOfKW9H
	PyQfZpqc9qZHk+2tunBi2HotcCdsgGhZM7iyHlB5n6pbBxWpG0u/zc6L/YzC4gjAfy9o+/pB3Qx
	Ybc5A5vVAO7yRDGImgFTHvGes03IUxhphA64RWHNt12nw+wgeuUy0ERRRD7uP6F4qnvEgXOFLOo
	1LXxagH979kZdl25wxRPCEMVsy3ECPPuqc734Pmw2HfumthcaAoeETK0gTnzHdG64DWyHJHEkQ3
	qoWOiWa0jIr9NcTTcpSG8rspdVZQsQxrvxgXRkxmoQWUthXGwzM0aaEslEU9FhTyccpdkBKXb95
	4TK3c/WkUif/zf2b8IYcEmcFbkjVtgT9UkFcIdy6YFObTYa5VNwAotwdajYY4S+OmreyDK6O6xF
	IDOKqneOb8g6g6WXMsqPdV065
X-Received: by 2002:a05:600c:678a:b0:4b6:5dac:b61e with SMTP id 5b1f17b1804b1-4bc368c9085mr12681795e9.32.1797071463079;
        Sat, 12 Dec 2026 02:31:03 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.31.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:31:02 -0800 (PST)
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
Subject: [PATCH v2 4/9] usb: host: xhci-plat: add Amlogic T7 support
Date: Sat, 12 Dec 2026 10:30:50 +0000
Message-ID: <20261212103055.170862-5-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212103055.170862-1-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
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

The USB controller of the Amlogic T7 reports 64-bit addressing but uses
only the lower 32 bits of each address. On a board with more than 4GB
of RAM the command and event rings can be placed above 4GB. The
controller then reads from the wrong place and never answers. A plugged
device is not detected, and the only message is "Error while assigning
device slot ID: Command Aborted".

Only the host role of the controller is supported.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/usb/host/xhci-plat.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/usb/host/xhci-plat.c b/drivers/usb/host/xhci-plat.c
index 94ab45c10c16..4a5065193e39 100644
--- a/drivers/usb/host/xhci-plat.c
+++ b/drivers/usb/host/xhci-plat.c
@@ -121,6 +121,10 @@ static const struct xhci_plat_priv xhci_plat_marvell_armada3700 = {
 	.quirks = XHCI_RESET_ON_RESUME,
 };
 
+static const struct xhci_plat_priv xhci_plat_amlogic_t7 = {
+	.quirks = XHCI_NO_64BIT_SUPPORT,
+};
+
 static const struct xhci_plat_priv xhci_plat_brcm = {
 	.quirks = XHCI_RESET_ON_RESUME | XHCI_SUSPEND_RESUME_CLKS,
 };
@@ -148,6 +152,9 @@ static const struct of_device_id usb_xhci_of_match[] = {
 	}, {
 		.compatible = "brcm,bcm7445-xhci",
 		.data = &xhci_plat_brcm,
+	}, {
+		.compatible = "amlogic,t7-usb",
+		.data = &xhci_plat_amlogic_t7,
 	},
 	{},
 };
-- 
2.56.1

