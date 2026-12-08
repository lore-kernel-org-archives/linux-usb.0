Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721917;
	b=wHv9sglcLzDhJfkef7vfcM9O83Lh8Wdj0j3jBjl1Fb1cijQFKLyFQ7ABmJB7QJ/11+Qs
	 3vhCGPq18Wxn+F/0Mk+mZ2PIb12FsFBYCF1/c81oobtp9Qf0thWqe3mA1MCXH2ir9O9Ua
	 JR6VC15QcESvHTjVMt5sd+wZvI+UHPynU7FQDxYQcBxcBeUsVQFQlh3iflrTCLCnaqOvu
	 A0dAaFLVWCnE2BFL86hxg3bmNFLPFSg8z4DxF8TNB6OnpWXANj9EDjiKzTzD+UgHcqxYS
	 tk0j1qE7AXcaaX44v+x5E9pqtr96JNUGv6y0w4s2U7ZBDFQJCHELOHZITyn2N8wAV/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=Nc8ryCDbAwDZLAMSLsoy7NSQqO7VMtIJA+V2VhZvVGo=;
	b=K6j5nqEg5/7ksMLNr1Ok3zXTRd5nQpHoH03t3L4B9nPfEhaVOPLiCY1LoDPoW+o1790P
	 GLHo0JxgAjWl0CVyIMmv628gAd8iWBx7T7f4fKHbrvpo4oDXEAH3UrNSgjusLF0bQKTr4
	 qqD4NwNHs+o9Uxu51iUFPmgnbwuThf0NfWEDMdKf35MSvnO2CoWoD/P7Biyg+ZFgZn392
	 2Uzi1WLmp2MTNG69qNoXovYwhLsN/c+cel4fYTW0xKVZyUBvaG6DSfNFmqgGXwfpwgObq
	 xS3Q6HpLu10VIC5IZk6O0z2URfu1yO78qF17ioG/XdQ5BRvgOjTsFQq5eg4CIWCGPMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=EGb5JGXh;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F5BC606A32D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 09:25:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F5BC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=EGb5JGXh
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so414352a91.0
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 01:25:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796721915; x=1797326715; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Nc8ryCDbAwDZLAMSLsoy7NSQqO7VMtIJA+V2VhZvVGo=;
        b=EGb5JGXhUxsu/V7CraO1tFk+fr7Al8H/UNAbqX7gwPSfiYh/lZTgli3Ox/FcteDi5Q
         /suThkFXUj2bGYvL+7Dcf51bxn8Wz02qoba6mFhcZ9tPoR0tZjIySUz1Y8oTtntKrcPJ
         +fSWC8Q7E0mGml5eYRCw8LCK6RBrl2xDZeQlU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721915; x=1797326715;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Nc8ryCDbAwDZLAMSLsoy7NSQqO7VMtIJA+V2VhZvVGo=;
        b=2GwyzkF1DdLvXXY9uHAGRwOS4gj3ZYLAaIDTdEd6S5/ZmPqej17ktG/my/5YUVUkG0
         uHxbfMqlcs4s/frHiNxTIfhlD1yks6M/xqXCg8tzNXcv869nMTcIDbQJO2PknhxPi+Om
         /a8hpDS9U7LKqg/sqVbTtJBNswLgjUDp+jAhZdkctlsg+3iXxFRyM5Ha/i0omETH/Fl0
         xMeqg8/FMEYg0ris5unjdJu8o2idzF0s8+YpCCFivsNCLEjb27SyIEwSFUmqEX1y28Qg
         bLfbZTRSvwmK6/bOFlL3xhpjI0vUnACkTfTXrpHHAjebtH54xv2o8oikvIctogsOs6xE
         ThJQ==
X-Forwarded-Encrypted: i=1; AL+hErH1KSm0HZ+aGSJl4MSjhsfc4KK1FxifaqtiJiHdRSpmxEaj+dhTmhczD2daoHcq2wTblLTOPCusVCQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEd8hw6d6c98T46SePb7T8jernhrF3AiLLvCUahyuNc5F3w+/97
	qqNMDB9aPUrYGfhvhTR7YYMIF7yD+aPdWywQOmuQ/FZUz+hjtfWK31jmOwYmMyla0g==
X-Gm-Gg: AZFdTZdvl6ihtYieMAo697SE5snx3qJYZA7jDT2YewWwTif0GzwVNVcBS026NZRdkup
	XKNb175DMYTlg3730j2vdKifCWuX7a7BAkSPTKnw3WknQB7orFffAhEXIlfgFb46OGnJi7+B6Qa
	ZmGISwLSOV/JNFVn37j97+aOQQCQVjLfDERuKnPliNc9OrR2InnpXR99MS4R+1jz0ELyoJUgbPA
	AIGxgVuBcweqvCmuKU4D7Qu01k6oBlL71USZqNNgddryrMoZ0J0194ANSD8+gcXOn2hk19efCUc
	9nNzP6AzSavDKmFRzWb2ut/gRZHVtcMPvrJ0uakrFm4hKGMB7BtnxhtGIdXffjjxiulLiSnjJ4v
	kom8r6s+HHjJ39wfCgpFcokBbhzebG2H85lQ6XkCy07Xw5YxQRsslE3jrSmvz36yD+ovW4CXKG1
	JgX6gbL7ff8rONIWFjjyJTOAvXSpIHJ+wRNc6hNXZ/3hqpCY2DLlEDD5TdekeV6aH5melSd87Jw
	1L8ip81IIsqy2+RSc8SkxkobKEBGgyiEqCrmzzPIZCcKiZ1hzYKK//gm78/Oq9X1przInuJx2LR
	LV5JmHgYqro/FBemnt1VRYQMmmUIUFJOZAc8Ij3NH2icl/j0cHlQ2BzQu9iOi6AjQUs7gh1QITA
	MMFawj7IOQabn4/3LDvkiXvykontJYsy1QU/Q0oYDZHts
X-Received: by 2002:a17:90b:53c3:b0:3b0:9a1b:b709 with SMTP id 98e67ed59e1d1-3b5e06de08bmr12395685a91.54.1796721915573;
        Tue, 08 Dec 2026 01:25:15 -0800 (PST)
Received: from fshao-cloudtop.c.googlers.com (123.142.199.104.bc.googleusercontent.com. [104.199.142.123])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd21117sm3373279a91.8.2026.12.08.01.25.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:25:15 -0800 (PST)
From: Fei Shao <fshao@chromium.org>
Date: Tue, 08 Dec 2026 17:24:55 +0800
Subject: [PATCH] usb: misc: onboard_usb_dev: Add missing GL3510 device ID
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-fix-next-gl3510-v1-1-bbe18158b6ce@chromium.org>
X-B4-Tracking: v=1; b=H4sIAObMF2sC/yXMywqAIBCF4VeJWTegRhd6lWhhNtZEWGhFEL17V
 ssPzvkvCOSZAtTJBZ4ODry4CJkmYEbtBkLuo0EJVUglKrR8oqNzw2HOcimQ+kzJytrS6ALia/U
 UJ1+xaX+HvZvIbG8G7vsBUcVJiHMAAAA=
X-Change-ID: 20261208-fix-next-gl3510-ed3218ff7ca6
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Matthias Kaehlcke <mka@chromium.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>, linux-usb@vger.kernel.org, 
 Fei Shao <fshao@chromium.org>
X-Mailer: b4 0.16.0

Commit b447e9efe50a ("usb: misc: onboard_usb_hub: add Genesys Logic
gl3510 hub support") added the "usb5e3,626" compatible entry in
onboard_usb_hub.h, but omitted the id_table counterpart in
onboard_usb_hub.c.

Add the missing GL3510 entry in onboard_dev_id_table, so the driver can
bind to the hub when enumerated.

Fixes: b447e9efe50a ("usb: misc: onboard_usb_hub: add Genesys Logic gl3510 hub support")
Signed-off-by: Fei Shao <fshao@chromium.org>
---
This is based on [1] that adds GL3525 hub support (added to usb-next).

This was spotted by code inspection while preparing [1]. Although I
don't have the hardware to test it, the change is straightforward.

[1]: https://lore.kernel.org/all/20261111103710.1393311-3-fshao@chromium.org/
---
 drivers/usb/misc/onboard_usb_dev.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/misc/onboard_usb_dev.c b/drivers/usb/misc/onboard_usb_dev.c
index c39b9c7de78d..68e2dee51c48 100644
--- a/drivers/usb/misc/onboard_usb_dev.c
+++ b/drivers/usb/misc/onboard_usb_dev.c
@@ -685,6 +685,7 @@ static const struct usb_device_id onboard_dev_id_table[] = {
 	{ USB_DEVICE(VENDOR_ID_GENESYS, 0x0610) }, /* Genesys Logic GL852G USB 2.0 HUB */
 	{ USB_DEVICE(VENDOR_ID_GENESYS, 0x0620) }, /* Genesys Logic GL3523 USB 3.1 HUB */
 	{ USB_DEVICE(VENDOR_ID_GENESYS, 0x0625) }, /* Genesys Logic GL3590 USB 3.2 HUB */
+	{ USB_DEVICE(VENDOR_ID_GENESYS, 0x0626) }, /* Genesys Logic GL3510 USB 3.1 HUB */
 	{ USB_DEVICE(VENDOR_ID_GENESYS, 0x0629) }, /* Genesys Logic GL3525 USB 3.2 HUB */
 	{ USB_DEVICE(VENDOR_ID_GENESYS, 0x0630) }, /* Genesys Logic GL3525 USB 2.0 HUB */
 	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x2412) }, /* USB2412 USB 2.0 HUB */

---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20261208-fix-next-gl3510-ed3218ff7ca6

