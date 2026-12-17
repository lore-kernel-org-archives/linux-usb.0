Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495761;
	b=kn2/UX9bRCoCx9DjT0uETSpkw5J4xEQSLZ5y19Cx3p74UbJGWxk8x5PDs3EN/5AeBJ5T
	 LI50j2zYYlQsKWSrKe8whA8XBj3j3bs1g4mqY91rWXQS9XIQ9zT2vEqCyTzDGEyxLq4yA
	 +Q4TMvVOY6V+wZ/VBqaatgQJ37jS2Tn4u/QrBxew5t3HH8J7tEiOJ97n42YW1EQu/Tr1D
	 EX2kXvBzX7mxdpZ1UCIQ7MaOPKqEug78cIRu+bcn7FJcMYC/oqVWW9Ggs8pUz66r8vqMv
	 RU05UrSvm4T7rSueYizRx7fBOMlqQKtSw1iempro5x8W8x8kG31/3oGyE7avWAdAtew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rVx9vPGgtlAyvRMKDKuWf4DATpgX/yv02QzmOc0r/ws=;
	b=H97gqw0WlLctZbhKvZ2Mp7xNtrNuSjYM0/PRjiZvSAZ7q7UEh24HsdnobN+I3QyoIYn3
	 L28JwiAGKDK+XFIBF/8SzjRXeiBY2/F4KiOvSNE7pweAJRdMTaaBqPT/UcRDoixvbJ0y4
	 gVxDyj5uzwEe093+Vx/vjeuMoZFAY0nrez5CXFXiS9oGMamnGtQbpQZB5S0xZVmAxauqW
	 ENLlE9AzGVudT9icJyGNa00ecBm1ziNoYehyRw9fOKB/YahsgPFEsYsyKUOJ9oryWz+Vv
	 ULFe2ne12/Ea6Fktyr34RS0Q0zez13n0n+py3D9ClvQl3WDU4D/kZE0Rw6nAQDbVxrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EIKYVfIs;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A7EE606A32C
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 08:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A7EE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EIKYVfIs
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b5912156e9so66636a91.2
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 00:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797495761; x=1798100561; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rVx9vPGgtlAyvRMKDKuWf4DATpgX/yv02QzmOc0r/ws=;
        b=EIKYVfIscqnvCjVJmLCUbhF366zbbrsqhzxO2BvidxR+9Ckr2MUmHkQVhF0Sx12twI
         SBe/fcZeAVvmMEES7bBAVzztgdViYzh827XQgEhuXCIjQTvEuzjJmOwHg0iQVxGvP00z
         5FG2E8PGNJNoMauQc0Oe6HXBDmVZVg+0ozmpHZpRmAjZs6SsmMZaro8RSkPrEebDAm3Y
         bAIP7+BvXA8ZnIYMJM0ity4YVwFhmbddUQq3Zh2XzRlkr2XW2eYiSnFmFYyherav2nSG
         BE3pPAbPJ+ZZWytZ6cNx+OyCRLDe8nO6pM1cnCYCeQYgN9Cv4w5ieJXbZiTBkRmPIc0b
         AKKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495761; x=1798100561;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rVx9vPGgtlAyvRMKDKuWf4DATpgX/yv02QzmOc0r/ws=;
        b=EXsTQNKC/WVmCAVPt/EI041l0sg/11+D7ytfePlp2Rql0sa4tNTTDdy4NeWNrZvV8E
         XPBZAC58MY4sQXM/6Ydy7ok7f7kQmbiK8Kd0oWOM7czdII/KKL2oQ4BsuDF+dCABjiQN
         ZuToZV/Ll/t2xe5lPZ8cF/XWAcmpL77KJj0IetyLhq6pbr/SI4G7Bmc5ayJUH9N0IMXO
         nrulXwEK/flz2EQHZxFr8D4s8dWqAFGE0BnavM07wSN+Lp5/7DX5WCd4jn2CKRg4xmr6
         1h7yZmNPNql3qNxRjx3h4+odh0mfyCpGGixnYVEeJ/xEvLDwhBZzhJfq4CAjKHWNljxd
         mY2A==
X-Gm-Message-State: AB4q+uHoVnI9kvhO37UOxINH/MFfx/Vq/h+OGn4ePiFvq3wvB7OyBL0+
	BF/z79vdVppZEQAYEjx1V0b9p/5xoViyOe5W3ZHhUPpxP6ud1b9Ag/YZ6Tntkn8EDCc=
X-Gm-Gg: AZFdTZdsUU3ZcToR+VVSJ/OdFxluS1G/i3fQL1it1wOyhoOaaC0EJ6XavXDfDD6XhNe
	ywFHHIBQcz6fiLqW1lYcDR2MzA7k4wsIBWcT3qlhNjwjQPeN1MIyEYRCRxNj6wLZQI+swa2IDEm
	L/zMeFgSXJaqqxo89pGUmpGZyw0RCHfmVgr7VPtLqN8aJFhvltaL9DL6W++sDNE7R3tOr1JKqGo
	+oJ8rur2yG8a+IOhC1wv/Qt53aGGruWxQXflRED2UP/5IAIX7o9GwbCCOPB6DzXvyP70SEoQ0Yg
	D6L9cwD5/1+dYWyjQhPfVNoWB4rYAg+ehEwOBT6XrzVnYnNEcf0j5ZuaEnfpqpTqsU6jr22jQtU
	O1TKFIr9nSZxhebqqwyw9wQZBkNBHinZJ380dydfadhFlTsp7eStx4oKKq07GneAjpDBeZBT0sA
	SsNSRKGlkM0gDF4wv/7j+/z22tMZqATACzRlAFHjwFv/BfG07xuRzNls56dW9pn9az6NlXJnxb9
	Wge02zTsuQC2Tt7MlNZp+50bnDiL95fU0+IWs2q188iK1orWeGMTuYYfUll81lt0z0zL/IjR3Le
	S3iKs0cG3933H+rMOlFoG8eUpc0a3NW/jkDoV9zPRGdmuR0UjS5xJkg=
X-Received: by 2002:a17:90b:1642:b0:3b5:dd3e:8fc8 with SMTP id 98e67ed59e1d1-3b96f197969mr1462964a91.0.1797495760676;
        Thu, 17 Dec 2026 00:22:40 -0800 (PST)
Received: from localhost.localdomain ([240e:36d:b07:b1e0::a60])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703c3esm7417094b3a.11.2026.12.17.00.22.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:22:40 -0800 (PST)
From: Jianfeng Liu <liujianfeng1994@gmail.com>
To: linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org
Cc: lujianhua000@gmail.com,
	fshao@chromium.org,
	Jianfeng Liu <liujianfeng1994@gmail.com>,
	Alexander Sowarka <alexander.sowarka@linaro.org>,
	Alexey Charkov <alchark@flipper.net>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Matthias Kaehlcke <mka@chromium.org>,
	Rudi Heitbaum <rudi@heitbaum.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Subject: [PATCH v2 2/2] usb: misc: onboard_usb_dev: Add Xiaomi Elish keyboard MCU support
Date: Thu, 17 Dec 2026 16:21:57 +0800
Message-ID: <20261217082218.451648-3-liujianfeng1994@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217082218.451648-1-liujianfeng1994@gmail.com>
References: <20261217082218.451648-1-liujianfeng1994@gmail.com>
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

The Elish keyboard MCU is a Nanosic WN8031F that enumerates as
3206:3ffc. It needs two supplies enabled before enumeration: 3.3 V
on VDDH and switched 1.8 V on DVDDH_BE1.

Register it with onboard_usb_dev so the platform side enables both
supplies. As a non-hub device it remains powered during system sleep.

Signed-off-by: Jianfeng Liu <liujianfeng1994@gmail.com>
---

Changes in v2:
- Name the USB vendor constant for Nanosic, per Fei Shao.
- Split the board DTS and the functional HID driver from the USB series.

 drivers/usb/misc/onboard_usb_dev.c | 2 ++
 drivers/usb/misc/onboard_usb_dev.h | 6 ++++++
 2 files changed, 8 insertions(+)

diff --git a/drivers/usb/misc/onboard_usb_dev.c b/drivers/usb/misc/onboard_usb_dev.c
index 20ae3fbbf6f9b..e264dd2c184b4 100644
--- a/drivers/usb/misc/onboard_usb_dev.c
+++ b/drivers/usb/misc/onboard_usb_dev.c
@@ -585,6 +585,7 @@ static struct platform_driver onboard_dev_driver = {
 #define VENDOR_ID_GENESYS	0x05e3
 #define VENDOR_ID_JMICRON	0x152d
 #define VENDOR_ID_MICROCHIP	0x0424
+#define VENDOR_ID_NANOSIC	0x3206
 #define VENDOR_ID_PARADE	0x1da0
 #define VENDOR_ID_PROLIFIC	0x067b
 #define VENDOR_ID_REALTEK	0x0bda
@@ -697,6 +698,7 @@ static const struct usb_device_id onboard_dev_id_table[] = {
 	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x2744) }, /* USB5744 USB 2.0 HUB */
 	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x4604) }, /* USB4604 HSIC HUB */
 	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x5744) }, /* USB5744 USB 3.0 HUB */
+	{ USB_DEVICE(VENDOR_ID_NANOSIC, 0x3ffc) }, /* Xiaomi Elish keyboard MCU */
 	{ USB_DEVICE(VENDOR_ID_PARADE, 0x5511) }, /* PS5511 USB 3.2 */
 	{ USB_DEVICE(VENDOR_ID_PARADE, 0x55a1) }, /* PS5511 USB 2.0 */
 	{ USB_DEVICE(VENDOR_ID_PROLIFIC, 0x2775) }, /* PL2775 USB 3.0 SATA bridge */
diff --git a/drivers/usb/misc/onboard_usb_dev.h b/drivers/usb/misc/onboard_usb_dev.h
index d08f1778647fd..d353cf000d878 100644
--- a/drivers/usb/misc/onboard_usb_dev.h
+++ b/drivers/usb/misc/onboard_usb_dev.h
@@ -177,6 +177,11 @@ static const struct onboard_dev_pdata rockchip_rk1808_data = {
 	.is_hub = false,
 };
 
+static const struct onboard_dev_pdata xiaomi_elish_keyboard_data = {
+	.num_supplies = 2,
+	.supply_names = { "vddh", "dvddh" },
+};
+
 static const struct of_device_id onboard_dev_match[] = {
 	{ .compatible = "usb-a-connector", .data = &usb_a_conn_data, },
 	{ .compatible = "usb424,2412", .data = &microchip_usb424_data, },
@@ -225,6 +230,7 @@ static const struct of_device_id onboard_dev_match[] = {
 	{ .compatible = "usb20b1,0013", .data = &xmos_xvf3500_data, },
 	{ .compatible = "usb2207,1808", .data = &rockchip_rk1808_data, },
 	{ .compatible = "usb2207,180a", .data = &rockchip_rk1808_data, },
+	{ .compatible = "usb3206,3ffc", .data = &xiaomi_elish_keyboard_data, },
 	{ .compatible = "usb3431,6241", .data = &corechips_sl6341_data, },
 	{ .compatible = "usb3431,6341", .data = &corechips_sl6341_data, },
 	{ .compatible = "usb5986,1198", .data = &bison_intcamera_data, },
-- 
2.47.3

