Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796918292;
	b=pQqKLw7A7a5kpPxBWtQjWCJQH4RBYUbOR4DFr8lgBKDxCkaM5dYGJwKCG1SvlarR64QP
	 lushTkSeE/bQxwHts3QKAUdzDrphKJfBOFsT7IGTZq0J/FujHQBTxgR20NIIAX+WuPwPE
	 Za1e3GnKJ0uJrMxSYAaON7Cyv37QMQWcdmXYEsqy83w1CwBPziUtQ01hdl6tusw8nRCLl
	 IVjXHTDAcsjQt2n8c8OPX/1Kwnai7r0ktTk5Jm8RLCYrlYDfRrkk6Jta9DN3BYf+mWVJy
	 v3Ba8i8PgHQYIT9CwUQ6vmY/nnhjxjMMoeHQ6GPc1LCBAuC3rQdCUB7Litais6HenqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918292;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kkWbh9T2aHQYe37qpu8KF95qAnZtQLLCmamM0/Ycbrc=;
	b=GxTSGX9G0JqoslQ7OUmQhsO7xGhEujSPWriAI/5FQMLwmM7pjHIZodLKFqokRbyUqR6q
	 i8+RBl0Btq/Xf/dDVP9AFA/t8SW5BGQb5CgGh+qu8jV78swFKoh+/ObmmSwV9jehTbVIq
	 pSUbUNRMOGPUhAtxKu0mpe6gZ/GB0rlGvF+nE1egExoMqPfCfLvt25wh6b7FVGNEHpJFs
	 aWaVEkHgY72e6uimpgFc46dj/j9Qc6Up+HqTRZCdLZbS4l9oc6dV6ynNKzHT/gEbwHW5n
	 IsfRr94ra6GESATONrFRQwgS8kV4UG4dl+AuKNI0Yd0BFo6JUy2UimR1T0MfHiyjdXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SOcq20WV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F88F606A335;
	Thu, 10 Dec 2026 15:58:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SOcq20WV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796918292;
	b=CYF2Y1u/1hzQwQhi0QSTZsniTLn8D3BAcUsb2ni7J5/X1te5IPisHyGNkasRlYmeo4/U
	 ULMxwbVq/khq0VOpdZLTWI7xglczkgbq7XUg2gb2xehIORSwy2TeEV31aRrnFZth3wAnb
	 FGFwgklBKarnxbQxgOwdU98262R/LFZEi54jJ7+nRkt+okoVHLw1Yy6eWyQn4BHh53KPB
	 xtEZsPIgJg2hd9B5In2HzjueMgvMQuRFtrs01uGQuOaoQMqmlIFgsvuQ9vboP5LozA2zI
	 4mygUpHJ/njhEmoGgC+bMsCE04YM6D7yUZAzrFXkoD7vWMnMqiIo2tXrH0ON4LIuQMA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796918292;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kkWbh9T2aHQYe37qpu8KF95qAnZtQLLCmamM0/Ycbrc=;
	b=EAqArXdkwfmmZs/AgdDWdeKu8A6FJabhzYpwzasbwals7m1KB/eDbRLTIm6Pxl/Xc0yM
	 YK/LNFsamlIux48fULJe5pFOvLU7fHDclRKC7allj1LJNm1ima2smcqZJ8mKBKZsnID+a
	 mYcJyG2o6qkOpc5s9V7ha2CAidag+1C7XqnS8hHbJVJKz86ejBCgrZyhvGQZJDZ/+Nmfo
	 rVxSlrR3QAc2vdtsCjMBUXQmp6tgcU9Q+wj1oo6mmWfkMFoSDk+P0I9zmnzimbb6n72nT
	 yFGeyJyGqQAOWIAcm7tN0+L2ao7gRPcZFsFVDS1Ji4XHOaaERyxUZZSkZddseLVWoWg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 874641F00A04;
	Thu, 10 Dec 2026 15:58:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918292;
	bh=kkWbh9T2aHQYe37qpu8KF95qAnZtQLLCmamM0/Ycbrc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SOcq20WViRVKebRe3TF8BvFKJWzOAtGob2PClrpLN+mMoLhGCzq78mFFDENwCVzGI
	 UB8EZmEvsKl6VwAOkf2BPFJbuKqwRTEi/HSfzsXYfnJiXdQqzWhi63jVyEX+C/lg1u
	 BSkAaWWulxF7QJYdjYwfAPCmVmOSJHxoUuM64FR9lBfYbKGcqpN0EaKGQau5Id9hEa
	 /i94ZYflisoXtzuITcOGPcO0GdNZjwVdHFVI5rFVSnsACJrhqVlQMfy2IcmxkUUZXM
	 XWDDSvkH629y26LcJjHftSb2Y4t2kSKeVxZHdu3VLhPYlTfFun86XpZYxRph4ud2tI
	 iPLcxm0DRtZyQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1895E52164;
	Thu, 10 Dec 2026 15:58:11 +0000 (UTC)
From: Alexander Sowarka via B4 Relay <devnull+alexander.sowarka.linaro.org@kernel.org>
Date: Thu, 10 Dec 2026 12:57:49 -0300
Subject: [PATCH 2/2] usb: misc: onboard_usb_dev: Add JMicron JMS581 bridge
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-add-jms581-dev-v1-2-26c6d085c2b0@linaro.org>
References: <20261210-add-jms581-dev-v1-0-26c6d085c2b0@linaro.org>
In-Reply-To: <20261210-add-jms581-dev-v1-0-26c6d085c2b0@linaro.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Matthias Kaehlcke <mka@chromium.org>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Alexander Sowarka <alexander.sowarka@linaro.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796918289; l=3111;
 i=alexander.sowarka@linaro.org; s=20261210; h=from:subject:message-id;
 bh=L3a/G7VE43DwnE4FrqfjEuIdoU8D31r82vw8aHWo2hU=;
 b=Y1rBtxdiRdZPXW3SHqK7pwFkK6+4sPzZlO+XtzVxm1+cEZjlMSURA01+9MsX+cfclPEAhQq1n
 AuNV94GpSAMBiEFkWLMP4C1xTbkER0qodyMqCRg5QKEu/T8m39nlH8y
X-Developer-Key: i=alexander.sowarka@linaro.org; a=ed25519;
 pk=oSYh11wid4qEzMbs6O8yuMq1qKM1+nALtONn8UHAEbA=
X-Endpoint-Received: by B4 Relay for alexander.sowarka@linaro.org/20261210
 with auth_id=1826
X-Original-From: Alexander Sowarka <alexander.sowarka@linaro.org>
Reply-To: alexander.sowarka@linaro.org
Content-Transfer-Encoding: 7bit

From: Alexander Sowarka <alexander.sowarka@linaro.org>

Add support for the JMicron JMS581 USB 3.2 Gen2x1 to SD /SD Express /
SDUC bridge (VID 0x152d, PID 0x0581).

On boards where the bridge's reset line is controlled by a SoC GPIO,
releasing reset before the upstream USB host/hub is running causes
intermittent late enumeration and READ failures (ILLEGAL REQUEST / LBA
OUT OF RANGE). Managing the device with onboard_usb_dev ensures reset
is released only after the upstream hub is probed.

No public datasheet specifies the reset pulse width, but 10 ms has been
tested reliably at both boot and runtime reset.

Signed-off-by: Alexander Sowarka <alexander.sowarka@linaro.org>
---
 drivers/usb/misc/onboard_usb_dev.c | 2 ++
 drivers/usb/misc/onboard_usb_dev.h | 8 ++++++++
 2 files changed, 10 insertions(+)

diff --git a/drivers/usb/misc/onboard_usb_dev.c b/drivers/usb/misc/onboard_usb_dev.c
index c39b9c7de78d..a848cff4c8b2 100644
--- a/drivers/usb/misc/onboard_usb_dev.c
+++ b/drivers/usb/misc/onboard_usb_dev.c
@@ -583,6 +583,7 @@ static struct platform_driver onboard_dev_driver = {
 #define VENDOR_ID_CORECHIPS	0x3431
 #define VENDOR_ID_CYPRESS	0x04b4
 #define VENDOR_ID_GENESYS	0x05e3
+#define VENDOR_ID_JMICRON	0x152d
 #define VENDOR_ID_MICROCHIP	0x0424
 #define VENDOR_ID_PARADE	0x1da0
 #define VENDOR_ID_PROLIFIC	0x067b
@@ -687,6 +688,7 @@ static const struct usb_device_id onboard_dev_id_table[] = {
 	{ USB_DEVICE(VENDOR_ID_GENESYS, 0x0625) }, /* Genesys Logic GL3590 USB 3.2 HUB */
 	{ USB_DEVICE(VENDOR_ID_GENESYS, 0x0629) }, /* Genesys Logic GL3525 USB 3.2 HUB */
 	{ USB_DEVICE(VENDOR_ID_GENESYS, 0x0630) }, /* Genesys Logic GL3525 USB 2.0 HUB */
+	{ USB_DEVICE(VENDOR_ID_JMICRON, 0x0581) }, /* JMicron JMS581 USB storage bridge */
 	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x2412) }, /* USB2412 USB 2.0 HUB */
 	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x2422) }, /* USB2422 USB 2.0 HUB */
 	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x2514) }, /* USB2514B USB 2.0 HUB */
diff --git a/drivers/usb/misc/onboard_usb_dev.h b/drivers/usb/misc/onboard_usb_dev.h
index ab99bf28649e..d08f1778647f 100644
--- a/drivers/usb/misc/onboard_usb_dev.h
+++ b/drivers/usb/misc/onboard_usb_dev.h
@@ -142,6 +142,13 @@ static const struct onboard_dev_pdata usb_a_conn_data = {
 	.supply_names = { "vbus" },
 };
 
+static const struct onboard_dev_pdata jmicron_jms581_data = {
+	.reset_us = 10000,
+	.num_supplies = 1,
+	.supply_names = { "vdd" },
+	.is_hub = false,
+};
+
 static const struct onboard_dev_pdata vialab_vl817_data = {
 	.reset_us = 10,
 	.num_supplies = 1,
@@ -208,6 +215,7 @@ static const struct of_device_id onboard_dev_match[] = {
 	{ .compatible = "usbbda,5411", .data = &realtek_rts5411_data, },
 	{ .compatible = "usbbda,414", .data = &realtek_rts5411_data, },
 	{ .compatible = "usbbda,5414", .data = &realtek_rts5411_data, },
+	{ .compatible = "usb152d,581", .data = &jmicron_jms581_data, },
 	{ .compatible = "usb1a40,0101", .data = &vialab_vl817_data, },
 	{ .compatible = "usb1a86,8091", .data = &wch_ch334_data, },
 	{ .compatible = "usb1da0,5511", .data = &parade_ps5511_data, },

-- 
2.56.1


