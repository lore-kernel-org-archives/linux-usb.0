Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209143;
	b=kNEW/pSmvYYLoDYf8jqNKRXAY7OVSmfKaDCL9Zau5eItlt/eW/wpA5aQk2+gbbColmZv
	 H2xnLh/Ybnz9KY0iqbWPmHGrxJODOjWAiSLZSExTf6XW0eTgVHWf3YW0orAnje8bmoGCB
	 3LEw6lueFLHe5D+NAYcUvcn5qeZLcYF327vzNTaNdLQbrJ4f4vPyabfHQuPrPBl7JTnsJ
	 SPw6cG879feXNj9/4pXBvPI2ZrQVqoYYW++xzQsR0V48shVYvnkdqCSzn76sUWTw4fseG
	 BijrtS9eoGV3uFPqS2IOFBzxIPRIWcKORhSvxY/4dyYaQvzE0flPXqFtN7RWljxzMCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bsYZBiziXNiCZZ8baXkPS/wsplVunL7ackA9+bdTEa8=;
	b=juwFJkmHwcLFCtZSQdCc4mKOCpkCew0LB5lqR8qt9yG6Ec+BpWnPtk2tTsU4dAl0CvSx
	 sqTcL6RrmFxyTCxIDKiTFQVqyztovLI6OtTTMi2sIv7K2GXh4MdpsjePLdRUr/yOinbRR
	 RdN6Mg9ir5IHE9e/69ndPry92iRQA3yYBdBQKyO3hjBTH49gfqDGPwWnsiCnHMd3xKWXX
	 GYw0fSsje04c9XdC9WIuwVyNisyiNEUExSzgBZbxuue362XYP5qpb4lScKHeFXQVJs7rw
	 OunJxcjhdKcdng+CPr6oZszMlMFasd0CbJ7Ab55WHvi6f5RQkydPh1/HQBUYC0Ycr8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qnCCXm9B;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A51606A31F
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 14:32:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74A51606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qnCCXm9B
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b2382bf051so1841194b3a.3
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 06:32:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798209143; x=1798813943; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bsYZBiziXNiCZZ8baXkPS/wsplVunL7ackA9+bdTEa8=;
        b=qnCCXm9BTtp31Vow8v7FswDQyMbVnVIGmwqzSQNSVU5uxK+F6vr6i8yfe17y0bCSvv
         uUey0UOS2bgcBZN0hLrjej0D4kdAIsQONHUC6k8I+4iFUuHao5YgZMExkxt7ZYXGCnyk
         1Ok+Z3JrY+rP1s/9DvFMrvCbHTOq8BwIonl2s8sSb8S5kkdbI8yPugrql1HHdu4eKmoT
         Kll03PhPYoO6BjqMJtH/nr0mfpYK8ThLUGdrcSlMe+yjIbgKLOx9zExHilzB636E6xJK
         0J4WGzqU7QplKESscPLw/Ucrb3UzQCnd4OdW+cv844fyT3B7waaZLAvSm2mDsxe7oYvQ
         PFGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209143; x=1798813943;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bsYZBiziXNiCZZ8baXkPS/wsplVunL7ackA9+bdTEa8=;
        b=eA6Ib9NBco+ubY+J0yZrHEIVnRRj+532fPHJFPtMYz3pD4dH8C1F8PQ4yl9UJ+kRr6
         olB4KoSZNJk9p1kXsQHn4TYjT0B3SFB15lITqsTldEU4Q6e+kyDa7lpVIl5Ec8K9/oXZ
         7vGBshvUUGbehDqJM5/HkkKAyYNKzdL7b3OExuc01iUlLohzuUszAcj0DriCrMGfFGZN
         mLquWzoQW0P5FJpk4ozUp6BFN/F3qyAB1cCpQ1qTSUZ2KXu6pwv+Ieng9sbG9r7OhE6+
         cyBkSsFMtr9U+KMxNyPGMh1eMKLzRS+W7FrRMZVyrxlmRSS2fTiwtKVY+dh+M38FsSJ5
         oUQA==
X-Forwarded-Encrypted: i=1; AL+hErGrc49JU4/g/kaeolUSJCgFo/igUIbmPDuChRYLgpLOJy5XVEIv0Mmc1aD+z/x+ATeqWiPc9uVGu7o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIxO2z+ibc14QJhX2SqEg3IbHSdwYx6zxs9lIxgm0y9SeS4XGP
	PlkNbqpjen6gZRr7W2iLlP1L3WbV+WbdjG8yzPu0nYrtCspbkii8TjCk
X-Gm-Gg: AZFdTZdg+VaUOKRcPn/YSDBBqXymVL2DRTBMI1+qt7YRgTbUDAhs5GEFVg+6riYdjqB
	oWfn2n3a10CPi1IzDgD2O6I/0pvJBD9tesl+M+lcMPMn1yeTOJh6P5ZHT1MTH4oQFNV6494x0+v
	0vSXh4dG2IrS+uP6F/ciIDK7ULglWdpZPV9je+QPPCddfaSMzOz0XhgMk+Nw1mb3BEfwsCQzZYr
	CP9m9i0rVDUlUfkkP/D2B3RKoRP+9XBmY3yDyjQOGiDQIV6nop9f0e5xyP9IMl5fUgDvVqnCTnp
	w9BUQ7WUPFFhawaoNJ0fzae7LrdTkK0fe9IhOVFRU94SSlLkbO/pGbEzm9fPhKTAu2nvumtAhVM
	KW8oPeZ0BbS1tSe4dN6TXP4DjnFCgwPRSu/XNzo44GpNuuI+EYkjJkiRK58fmv9750qxrF7M7tX
	7FN6x9EHJ21Iw19EQwfmoa4S1h3oU5V8EqEwWlEjeBjaA+OlCKPXjbJC/4tIadhgaTBxYCopqLc
	+bl+qsUClir5F5z2QHShbKbkN+lHTNPDuYwPHGGlCfJnqgxBjtz7KPsG78AocOnPjsg45vfR5EI
	F4xqAFo1OSjljmd5/kTugirhf16ucQMOVhjRZHf73IRlBw==
X-Received: by 2002:a05:6a00:408b:b0:898:3898:3826 with SMTP id d2e1a72fcca58-8f274c64bbamr9981196b3a.14.1798209142683;
        Fri, 25 Dec 2026 06:32:22 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24625346fsm15175144b3a.27.2026.12.25.06.32.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:32:22 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Vladimir Zapolskiy <vz@mleia.com>,
	Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>,
	linux-usb@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: gadget: lpc32xx_udc: free IRQs and drain pullup_job on teardown
Date: Fri, 25 Dec 2026 21:32:16 +0700
Message-Id: <20261225143216.1217393-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

lpc32xx_udc_probe() registers four IRQs with devm_request_irq() and
devm_request_threaded_irq(), and both lpc32xx_usb_vbus_irq() and
pullup() schedule udc->pullup_job. Neither lpc32xx_udc_remove() nor the
probe error paths free these IRQs or drain pullup_job before destroying
DMA pools, disabling the clock, and dropping the ISP1301 I2C client
reference.

Free the IRQs and flush/cancel pullup_job before tearing down DMA,
clock, and I2C resources on remove and probe error.

Fixes: c67d4262f617 ("usb: gadget: udc: lpc32xx: rework interrupt handling")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/usb/gadget/udc/lpc32xx_udc.c | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/gadget/udc/lpc32xx_udc.c b/drivers/usb/gadget/udc/lpc32xx_udc.c
index f692ee46f828..df97665de349 100644
--- a/drivers/usb/gadget/udc/lpc32xx_udc.c
+++ b/drivers/usb/gadget/udc/lpc32xx_udc.c
@@ -3117,7 +3117,7 @@ static int lpc32xx_udc_probe(struct platform_device *pdev)
 	if (retval < 0) {
 		dev_err(udc->dev, "HP request irq %d failed\n",
 			udc->udp_irq[IRQ_USB_HP]);
-		goto err_destroy_pool;
+		goto err_free_lp_irq;
 	}
 
 	retval = devm_request_irq(dev, udc->udp_irq[IRQ_USB_DEVDMA],
@@ -3125,7 +3125,7 @@ static int lpc32xx_udc_probe(struct platform_device *pdev)
 	if (retval < 0) {
 		dev_err(udc->dev, "DEV request irq %d failed\n",
 			udc->udp_irq[IRQ_USB_DEVDMA]);
-		goto err_destroy_pool;
+		goto err_free_hp_irq;
 	}
 
 	/* The transceiver interrupt is used for VBUS detection and will
@@ -3136,7 +3136,7 @@ static int lpc32xx_udc_probe(struct platform_device *pdev)
 	if (retval < 0) {
 		dev_err(udc->dev, "VBUS request irq %d failed\n",
 			udc->udp_irq[IRQ_USB_ATX]);
-		goto err_destroy_pool;
+		goto err_free_dma_irq;
 	}
 
 	/* Initialize wait queue */
@@ -3145,7 +3145,7 @@ static int lpc32xx_udc_probe(struct platform_device *pdev)
 
 	retval = usb_add_gadget_udc(dev, &udc->gadget);
 	if (retval < 0)
-		goto err_destroy_pool;
+		goto err_free_atx_irq;
 
 	dev_set_drvdata(dev, udc);
 	device_init_wakeup(dev, 1);
@@ -3157,6 +3157,15 @@ static int lpc32xx_udc_probe(struct platform_device *pdev)
 	dev_info(udc->dev, "%s version %s\n", driver_name, DRIVER_VERSION);
 	return 0;
 
+err_free_atx_irq:
+	devm_free_irq(dev, udc->udp_irq[IRQ_USB_ATX], udc);
+	cancel_work_sync(&udc->pullup_job);
+err_free_dma_irq:
+	devm_free_irq(dev, udc->udp_irq[IRQ_USB_DEVDMA], udc);
+err_free_hp_irq:
+	devm_free_irq(dev, udc->udp_irq[IRQ_USB_HP], udc);
+err_free_lp_irq:
+	devm_free_irq(dev, udc->udp_irq[IRQ_USB_LP], udc);
 err_destroy_pool:
 	dma_pool_destroy(udc->dd_cache);
 err_free_dma:
@@ -3183,9 +3192,15 @@ static void lpc32xx_udc_remove(struct platform_device *pdev)
 		return;
 	}
 
+	devm_free_irq(&pdev->dev, udc->udp_irq[IRQ_USB_ATX], udc);
+	devm_free_irq(&pdev->dev, udc->udp_irq[IRQ_USB_DEVDMA], udc);
+	devm_free_irq(&pdev->dev, udc->udp_irq[IRQ_USB_HP], udc);
+	devm_free_irq(&pdev->dev, udc->udp_irq[IRQ_USB_LP], udc);
+
 	udc_clk_set(udc, 1);
 	udc_disable(udc);
 	pullup(udc, 0);
+	flush_work(&udc->pullup_job);
 
 	device_init_wakeup(&pdev->dev, 0);
 	remove_debug_file(udc);
-- 
2.25.1

