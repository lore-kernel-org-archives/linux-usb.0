Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962259;
	b=0DkKiyMpE9JrFUsWfo9ys5ohxjn7SXW5fqGBy06CGmO08FQcnNgUwZcW7Xh9kMZR8Hsa
	 G50yDsNvHi+7UyjLBHl5vafHlNQPUQBKJhjjkmiyxflvQlEcKcqDWRl5/N5+vV4BBwJ5i
	 YlcK2En8AkyIA7wEdpVYdC/A22GaTs5tbmQfnPSBOQUNIBrwBWzZRYVXmd4XGhM/4tR4M
	 bcGGU7uu/UYGqYiAbfA/pQ9UO3cYLZri2pBprX0deQmy0bsW2g8dxSd/ph5gl7wwkZfjy
	 G0jDhVfCbfi07sNCWzcKbSZ0k7rSNzPrjr5irLZBljCaGLDa9Ew5l0GHaBMQ4Qu7NjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9mAlH3xK+km8TJZCDDRKaDSLH58S7ZQm0g5vaHADpb8=;
	b=tp5EghFjtowLTCtphAd+ipk2K//3tdR2uCRmD81INtJ2CtVCstp+OrhbgW2iNhAArFwu
	 1hghfyGfNAOFYvx9ZAKqcX3sMsbc4ZqyHbwHlqT7k/HRGSjGXWnCX/OtwtIF256WC8nk9
	 J4hujwOKYzX4xq5BFENU01cIRHAzVG0hMzjKABpL5sd03qigu1sS1vWZkKuxNo+0WhJ8r
	 PvDrKV67DpWKfVuVjSKYqDOrqBwGb/N/BIl5/P+Qw11DDsY+mfzYFqq5D3nuJxwpmXD6S
	 Vyum/PRaC9tswXG5nQGmdjwzXud+4l+O9YNqOv/SvioAK3nilS7QQm2Kn2qGKswLgSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kes6FiCs;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE42A606A683
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 17:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE42A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kes6FiCs
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so8315095e9.0
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 09:57:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962257; x=1798567057; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9mAlH3xK+km8TJZCDDRKaDSLH58S7ZQm0g5vaHADpb8=;
        b=kes6FiCsG77/uDE0epJlASpKmktj4Mosokf7mrFMMVGIyx6z3/b43kvxpjNetG5urp
         PkgHTi1BiINUXGZUODs/KzEI9Afwo8ROWtzMlzUZBGWD6flelb6dvnpGkJxyjCXGKH2Y
         SHDwK1qLHfKB+vI7P0uO/2bRaL7CaTxY1moKZ1EjcM1DrArUzoG/rfX1l/FVmVteTKiS
         8AYuYa5psdfGreEs0DRL+qpJPrHGKzy2HlLjIBmkQAC6VNn51LN4y4VyuNUcrdlpvFTg
         +4LhgD09rPhzho4hRwmgd5xOcz7RviHibCeW15biUfBhZKD2zumxKQa1bidhLJICZtiT
         FYew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962257; x=1798567057;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9mAlH3xK+km8TJZCDDRKaDSLH58S7ZQm0g5vaHADpb8=;
        b=GaK3tC/9xCv+pkUQyGCTyCA/C1I2sF+yCbVZ3vsoQt246lSnqfwzTZzCOkGzFIm529
         29+BO35QrIKJsXUIqGioVeoz8BC7Z1PFXzWTn6n6RxSzn/xoKiVRF5UwSFNPa9x3k/k1
         hvOCOLczfiH1xKI2RXanPpL/XurnyyxKRwNf85CYLru/XtDF3YdSUDl3TpKVKYxR6r1X
         2QniRAYUeeSYyU6p03/SiiZZmdjhwqTEOZxit80ix7wUh3HxbAZFkLm+x5lY+duklLpH
         SDirrZzCLjl2MQtvq0B3LlS+wwK3wf3EokrXPsEuuwDY0Pt+W4TGZLudWnXalv2CY32G
         jt3g==
X-Forwarded-Encrypted: i=1; AL+hErF4r8c92LxluGk7ojcItf3UDF6bIxi79zmpYYtVxJ0qNv1IAMQfIB7w6UOwc5/7A5LYKJb5id9JGp8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfoJunLWp4aBXDl/GnEod9+kvWoGcxbwfHeDLih/bj5SW+Tuqi
	U7dSxzhjHUcpEC5aexiTu+4x6bDYASH236GuybRAs6cswaBFlo5XCawr
X-Gm-Gg: AZFdTZce6vroS+q4CDHCBgw7Z3RhLxdhB0k9UEeSAh9WnHc/cbuVYjKMWNL7fYvUO1k
	VP/8zL/Mjb6dQWUX2UibTN8Gb6Ajkoi+VcwvGeQK+NxXo0OUaIWfqxKmCxbq2xPnkbtwXsfScP7
	yMnll97VQ6uXtJTUhMp8BiA54drBJGsGGCb0s5+ixmO0K9ZEiECGk1eZRFZslN9B6wB7S9pyi6t
	NR1raHNSTtS6fmoTTTL2zYPeEROvfX3dEDUNzCE+V107ZFYvk5QzKH0t3qZs/EHf5Uq0OdkLZPm
	oxbY+PPxp6QNHHaajz9zSAaXdhubRUgkFLWxsguOQOgn6AMsfRywQf2uimjuHTM9EcOWkE0ADgt
	i3hxEuVNV2k9aP+gSa/kQaytqAGvFhHVKUq1CPYMDM0/z8EuLLmeOMCy0qCI4Cc57YNASUtuKGp
	U/gXW5VXTkjMDTMZPip77etWDqh678yEfo0EDvzCA35RucVpT/v3n+ek+EiiR8NnplATumIka48
	3fQ9zMf3hE3DHGsCbbiM1qafn/dMrfRxZsbqcaTv7XnXQW1U1E/OQzodZycoQCelsfFo/Sb62Al
	pEPTgvlW85YAR4PH4YQBq1bOWs4EivN7InnS44rzT0PeHIAOI7JyVWx8lYQzAKALgW6jM4QKLaA
	OFj4XbxZ9PxFAFNhmzyc+uEVQ/YCquoCi/ynC9IPdPtHLiTOcMc6F7LnTRpw9I6cq9uQQnm/3tf
	KJCm+rOBrkbMNI3PPkHheYuYk3F2PXEm0ilB5NFad6NOYlVOssLwox0505lsAf
X-Received: by 2002:a05:600c:3150:b0:4bd:bc0a:46a7 with SMTP id 5b1f17b1804b1-4bdcf8cffebmr56759235e9.20.1797962257367;
        Tue, 22 Dec 2026 09:57:37 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm8663347f8f.26.2026.12.22.09.57.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 09:57:37 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	Michal Pecio <michal.pecio@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH v5 3/7] USB: cdc-acm: poison the read urbs together
Date: Tue, 22 Dec 2026 18:57:28 +0100
Message-ID: <20261222175732.58496-4-ms1qaz@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222175732.58496-1-ms1qaz@gmail.com>
References: <20261222175732.58496-1-ms1qaz@gmail.com>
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

The read urbs are poisoned one at a time when the port is closed and
when the device is suspended or disconnected, and each usb_poison_urb()
waits for the host controller driver to give the urb back.

Use usb_poison_urbs() so that all unlinks can be handled together.
acm_submit_read_urb() does not log the -EPERM returned for a blocked
urb.

Time in ms spent in acm_poison_urbs() when closing the port of an
ESP32-C3's USB-Serial/JTAG (60 closes), and in usb_dev_suspend() for
the device during s2idle with the port open (10 suspends before, 20
after), median and maximum:

                         before        after
  close, xHCI (Intel)    1.5   2.5     0.37  0.45
  close, OHCI (A20)      17.0  17.9    2.0   2.1
  suspend, xHCI          1.5   3.1     0.25  0.42

On OHCI each urb waits for a 1 ms frame; what is left after the change
is one frame for the control urb and one for all the read urbs together.

The "after" column was measured with an earlier version of these
helpers, which unlinked the urbs in array order with usb_unlink_urb().
As usbcore is built in on these machines, the helpers were copied into
the cdc-acm module.

This patch and its description were drafted with an AI assistant
(Claude) and reviewed and tested by me.

Signed-off-by: Mateusz Sikora <ms1qaz@gmail.com>
---
 drivers/usb/class/cdc-acm.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/usb/class/cdc-acm.c b/drivers/usb/class/cdc-acm.c
index 666969ffd..f076de825 100644
--- a/drivers/usb/class/cdc-acm.c
+++ b/drivers/usb/class/cdc-acm.c
@@ -155,8 +155,7 @@ static void acm_poison_urbs(struct acm *acm)
 	usb_poison_urb(acm->ctrlurb);
 	for (i = 0; i < ACM_NW; i++)
 		usb_poison_urb(acm->wb[i].urb);
-	for (i = 0; i < acm->rx_buflimit; i++)
-		usb_poison_urb(acm->read_urbs[i]);
+	usb_poison_urbs(acm->read_urbs, acm->rx_buflimit);
 }
 
 static void acm_unpoison_urbs(struct acm *acm)
-- 
2.54.0 (Apple Git-157)

