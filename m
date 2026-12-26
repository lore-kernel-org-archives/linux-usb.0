Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798263432;
	b=fS4y0/79n4sJ116+I8l8AjrneSBzvnWtZS7Z+fP+wv8r7lGTAQG+SwjLlVGpEpWrR6Xu
	 0yZFmXlJmkj3RsMmo0PxjNhhC9nisZMALqWLfEZJE/G9QnBzfd5i/u8ZgB3o4Mb7EF4UH
	 3dDnCs9USTVULKriUYipU+wDmGptWcgfQYbc2GRI+fVFu7gk/n6iUIN+KVwjFsg5nxvvR
	 4nUewksT3qhNzUx0ab1HhBVqj6DOyq7csxDFpid5KObRdu5wsN0wgEw0uYpZsOgGK/nDx
	 a4iQoEFrfhqXAq/PzZ05uu4/Q6n6W163NnnImMmvuPaLLWW55yzQaRZUimP7116linw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798263432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=64BDTHWnjlmv3jonImIfkO0ALdlW/4t6xIDuoXcH7bU=;
	b=kS9nynfSlsjhBSfzTQHPwDgRWpARCp3dLhpbEwExXSzVcF8UTczXiR8C3cgRf1WhdxWw
	 BCIeNu/m3J3oV1sHns2ksG8j/lQ/7zTLnks3e/NPOkqJuDwRbPJrwwnKMAzFEstOIfWAL
	 kgAlqFQc1thogaxZRlKpoO8m7YsVEkKgZ/HlktjIZYQ7fMRNWsY0PK1SuMFmSuE87OeGg
	 cX/V8DegD7fyOaPUfQDMRum3IciD2TlwIepwe8cbIi+//G6Y/8mld7k+ZZ+QERQzFL45F
	 p7y4aN0sMlYKwyvJbLZ5rjXzu0rMfeqZoagdBiPi1WrEMyfqZpqSETK68KK5sRN2z9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g4M4jDbo;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8500B606A31A
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 05:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8500B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g4M4jDbo
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38ab8092b33so6133820eec.1
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 21:37:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798263431; x=1798868231; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=64BDTHWnjlmv3jonImIfkO0ALdlW/4t6xIDuoXcH7bU=;
        b=g4M4jDbobHugrpYMb++AE/Ooj6fMxv+RjGuiZ+v3bWkN2A7w3Sisguwu0wNlW6rydt
         C4ScQ4ztT4BbGXfvgnTt+pP1jD2J/kgZwkE0d+n4GYJ613nNSuP7S7xVDJC9nQbk8+A9
         iCLuxnVwu10Lt7lSC+I+M0czSp9Peze36Ibe/Qdqx8So9WPX1eoTfS9sHrPQzKvLmJAf
         IXjqq6+0i+x80U9m/i214R8vtEciP4+BMfjp4sDP+xqi9dG5r6CaRRtmA6wUd7lD8wQw
         aKkdUaBt7IFUO3+JeGAc0r8E3ke/Af4JmuXVnMbv9Zk6AdWHXqqVc48w28WxzXrd5buF
         9sfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798263431; x=1798868231;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=64BDTHWnjlmv3jonImIfkO0ALdlW/4t6xIDuoXcH7bU=;
        b=I7S2DVanehoK2P1JT4Pw6mWchabXSaLN6J8q6Ar4PtbsN+Nu2bn9K7j+uaUgFHUnt3
         s4QwIad4eodUvzSdBzPgaj60dKtW1w03eJPBBh0ulyw1hO35EHve/HynOM2jN1Fnqwsr
         CgmABeSbQejHVNwqG6aZm+dh1xocgVfbGda6ZiuIO2KFREp9HDOQW6+2Ls/Avmq4Xl0X
         WIio+duRFayOIqz1EkNQ07myqeX9eTsa666qcBW+fw9+L40zFP2mSdBGCZshycGJMMGL
         yZbTZy8+UjLJALf8yHFFcz5lYzTMZ+m9FnDZI9oaTynLcz7VTFiMzaAZpjl8HE7ZHGM6
         kdCg==
X-Forwarded-Encrypted: i=1; AL+hErEZbDP/hyYbGR2ny0Medd9lox/8cYnRXljh6knlVl4HY+bArp2zV/5qc8XO6De0jeXAnvRcNBF99HM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEv+Q0w+N4STDS8ee/9dufZt0sFaUwaum43hMaVpVVGwdr9Si0E
	akmqiH9O30wosikLqyAkmp8J0pazzDyuQmm9msA9kToncy+jBhOntPxs
X-Gm-Gg: AZFdTZdNSI0eIPa0GCrUh92nvLy+yMliABjIaUoZAQ7ouymrudsGh45uJMFzw8L53Ao
	xulPL7N8Mjxfzbz63zJTGBgZ/nzU3pAeu4zrw7txleltJ0WfeNzQbXwPRZJn2t8OXp5R9XPsEKj
	VGgl6TVXVAVUdmL8W5M0MqAkE+YhCbww9+o9WdPeRL21ndUvtfsoqLcb3EBJYhuvXNTuv8MQDCl
	+4QbAMjEA9v+3k2z+4EN6n62MgpsAswG8CkyAUiLfQz2xyL2fPl64ajf5p8WHFmk6DO+7JIN/lk
	hT2X1YCh55mP/MIvoIkBGv1HuIobFOMGLTyisu1eqZDr4U9raSb+0s1mQLk9/k/MxchQdKRcP53
	y6d/DjjxPg6EUTrksCMx7kgZ99AEudGbZBt6wqVl4SRWMYy4MdpQbwm0BqLjBhANkSXKe6ewLzF
	DyivS59lRqMjK3A8ZNPVlwzYjuNpGxOsu2XDSPd+yQ3cxl+cMcOSCGes6UjwxJ8AzNoKNm/7vhr
	5tCHe/3u9b7htWlDlE7gqy3DiAvrhJbtoql3vDIH6IwXf4nAnGcPGuCmcW4lc+RwAn7k+4Gkws4
	E/16+kDVyXCYb2m5xmR6yIfgic9GvhVqSL6r49UXpdZn7A==
X-Received: by 2002:a05:7300:7313:b0:38d:19f9:e110 with SMTP id 5a478bee46e88-38d19f9e322mr11071656eec.23.1798263431340;
        Fri, 25 Dec 2026 21:37:11 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d15cbd6dcsm25948702eec.5.2026.12.25.21.37.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:37:10 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Vladimir Zapolskiy <vz@mleia.com>,
	Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>,
	linux-usb@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] usb: gadget: lpc32xx_udc: free IRQs and flush pullup_job on teardown
Date: Sat, 26 Dec 2026 12:37:05 +0700
Message-Id: <20261226053705.3919638-1-congnt264@gmail.com>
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
devm_request_threaded_irq(), while lpc32xx_usb_vbus_irq(),
lpc32xx_usb_lp_irq(), and pullup() schedule udc->pullup_job. Neither
lpc32xx_udc_remove() nor the probe error paths free these IRQs or drain
pullup_job before destroying DMA pools, disabling the clock, and
dropping the ISP1301 I2C client reference.

Switch to non-devm request_irq()/request_threaded_irq() so all four IRQs
are freed before teardown on probe error and remove, and call
pullup(udc, 0) + flush_work(&udc->pullup_job) after freeing all IRQs.

Fixes: 408b56ca5c8e ("usb: gadget: udc: lpc32xx: simplify probe")
Fixes: 24a28e428351 ("USB: gadget driver for LPC32xx")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
Changes in v2:
- Switch to non-devm request_irq()/request_threaded_irq() and free_irq()
  instead of devm_request_*irq() + manual devm_free_irq().
- Drain pullup_job with pullup(udc, 0) + flush_work() after freeing all
  four IRQs (including IRQ_USB_LP) on probe error.
- Update Fixes tags and mention lpc32xx_usb_lp_irq() in commit message.

 drivers/usb/gadget/udc/lpc32xx_udc.c | 42 +++++++++++++++++++---------
 1 file changed, 29 insertions(+), 13 deletions(-)

diff --git a/drivers/usb/gadget/udc/lpc32xx_udc.c b/drivers/usb/gadget/udc/lpc32xx_udc.c
index f692ee46f828..cb8e19bb2c4c 100644
--- a/drivers/usb/gadget/udc/lpc32xx_udc.c
+++ b/drivers/usb/gadget/udc/lpc32xx_udc.c
@@ -3105,38 +3105,38 @@ static int lpc32xx_udc_probe(struct platform_device *pdev)
 
 	/* Request IRQs - low and high priority USB device IRQs are routed to
 	 * the same handler, while the DMA interrupt is routed elsewhere */
-	retval = devm_request_irq(dev, udc->udp_irq[IRQ_USB_LP],
-				  lpc32xx_usb_lp_irq, 0, "udc_lp", udc);
+	retval = request_irq(udc->udp_irq[IRQ_USB_LP],
+			     lpc32xx_usb_lp_irq, 0, "udc_lp", udc);
 	if (retval < 0) {
 		dev_err(udc->dev, "LP request irq %d failed\n",
 			udc->udp_irq[IRQ_USB_LP]);
 		goto err_destroy_pool;
 	}
-	retval = devm_request_irq(dev, udc->udp_irq[IRQ_USB_HP],
-				  lpc32xx_usb_hp_irq, 0, "udc_hp", udc);
+	retval = request_irq(udc->udp_irq[IRQ_USB_HP],
+			     lpc32xx_usb_hp_irq, 0, "udc_hp", udc);
 	if (retval < 0) {
 		dev_err(udc->dev, "HP request irq %d failed\n",
 			udc->udp_irq[IRQ_USB_HP]);
-		goto err_destroy_pool;
+		goto err_free_lp_irq;
 	}
 
-	retval = devm_request_irq(dev, udc->udp_irq[IRQ_USB_DEVDMA],
-				  lpc32xx_usb_devdma_irq, 0, "udc_dma", udc);
+	retval = request_irq(udc->udp_irq[IRQ_USB_DEVDMA],
+			     lpc32xx_usb_devdma_irq, 0, "udc_dma", udc);
 	if (retval < 0) {
 		dev_err(udc->dev, "DEV request irq %d failed\n",
 			udc->udp_irq[IRQ_USB_DEVDMA]);
-		goto err_destroy_pool;
+		goto err_free_hp_irq;
 	}
 
 	/* The transceiver interrupt is used for VBUS detection and will
 	   kick off the VBUS handler function */
-	retval = devm_request_threaded_irq(dev, udc->udp_irq[IRQ_USB_ATX], NULL,
-					   lpc32xx_usb_vbus_irq, IRQF_ONESHOT,
-					   "udc_otg", udc);
+	retval = request_threaded_irq(udc->udp_irq[IRQ_USB_ATX], NULL,
+				      lpc32xx_usb_vbus_irq, IRQF_ONESHOT,
+				      "udc_otg", udc);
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
@@ -3157,6 +3157,16 @@ static int lpc32xx_udc_probe(struct platform_device *pdev)
 	dev_info(udc->dev, "%s version %s\n", driver_name, DRIVER_VERSION);
 	return 0;
 
+err_free_atx_irq:
+	free_irq(udc->udp_irq[IRQ_USB_ATX], udc);
+err_free_dma_irq:
+	free_irq(udc->udp_irq[IRQ_USB_DEVDMA], udc);
+err_free_hp_irq:
+	free_irq(udc->udp_irq[IRQ_USB_HP], udc);
+err_free_lp_irq:
+	free_irq(udc->udp_irq[IRQ_USB_LP], udc);
+	pullup(udc, 0);
+	flush_work(&udc->pullup_job);
 err_destroy_pool:
 	dma_pool_destroy(udc->dd_cache);
 err_free_dma:
@@ -3183,9 +3193,15 @@ static void lpc32xx_udc_remove(struct platform_device *pdev)
 		return;
 	}
 
+	free_irq(udc->udp_irq[IRQ_USB_ATX], udc);
+	free_irq(udc->udp_irq[IRQ_USB_DEVDMA], udc);
+	free_irq(udc->udp_irq[IRQ_USB_HP], udc);
+	free_irq(udc->udp_irq[IRQ_USB_LP], udc);
+
 	udc_clk_set(udc, 1);
 	udc_disable(udc);
 	pullup(udc, 0);
+	flush_work(&udc->pullup_job);
 
 	device_init_wakeup(&pdev->dev, 0);
 	remove_debug_file(udc);
-- 
2.25.1

