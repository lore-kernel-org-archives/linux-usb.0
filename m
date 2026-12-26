Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798285825;
	b=PAv2pg3GDO+SR4vAUzDutaDbzL2EoSwCZSfgVIvJM3U2Pq/H1f4rDDT2iG3uvBDk7PwC
	 b8sIgwAN+lvRypEwjjLfkJ2hfjN2ZVGPgVv/k/An/zPY84PCKahnrRQ0rGYHchmPwufbf
	 xrW/lwzby1D0m8B1c0Nx1rHBBTBXS4+ilmyWeHpMaSD7EoZFeE30nBP24KbyQFf9cUc/+
	 PnQFeMHdZ+4XvFbaAvtPqfoOIh9ioT4Gd0qje/mLntWq+G9+VNSpdvUx3uQYW6B2cRpDD
	 +0kgPR/NHpTqMtb2dwSbeNSeR2bsx2dPp6w5CihPZUj0aWuESWUCT/WS3Nh9RLTT/Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zLKiMiNHX/LNyeB8uu+eXHPav39B+8CgtWXgE+7fOfU=;
	b=oHh+IkWDjX9iD+f93kNN6r3jUbqKWXJ+KImZLVyvZnVc5hJ07IVjQCWaRu/0Fz4fYxRQ
	 KKVqz5WrP8M2cBmAx5ksVI1k2XQeAjYH+g6XcXF1/tfR88IKqoze1pYywKgac/sXnu8Xb
	 NMU0D7yfz2ICjLWbrAo+L+CxfrnTzjioZqon8WBISwAuc4KAgOS7md2oYd1PKMUsOXakl
	 R2Z0fHwv94gBuruM9m7s3HjDTph5EghHVeCHXbLi84C22Nikr1tcQGK2VuTPsEbam1QxJ
	 GtaGiO3czD/XLzq1nsFuBQn3C7tZGzhdfoEH0fGA0jPx9JYkSchetaMc+q+ew7daoig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vbO7rOZ5;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A14F606A699
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 11:50:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A14F606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vbO7rOZ5
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f15e363f36so590304f8f.2
        for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 03:50:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798285824; x=1798890624; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zLKiMiNHX/LNyeB8uu+eXHPav39B+8CgtWXgE+7fOfU=;
        b=vbO7rOZ5aCARCvoHifsBvgaDoNPJNekiB5tOlSVPNaB2dtNf+kTnVmV819Bc1TcmbJ
         ps9IcLPHIwEooBe79GCUXDpCwf0P9inj6LWcEvu+LHgOxzM8bmvZ63FL31LzqRaV9tBs
         5jvWJt0wfBu/0gU/yuUw3r6BekKFRAKrKeBLgpeN1+bRYR/KhWXYqHPSx2FEPE8+aiz5
         Dxef2lWway8+LvcVUF2XznYR+bUUhnjF6H2HLgWHrx07ssxlOkSV1s2HLp3wwnbS7kZu
         t5TnPWpwgRcGnF1q08ZvqT6XZ0MGYEM6WXPSXq+nQIG2vct5iHvWXUOe9SVTzDVq4qED
         snxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798285824; x=1798890624;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zLKiMiNHX/LNyeB8uu+eXHPav39B+8CgtWXgE+7fOfU=;
        b=EFzJGACjkQzrjkU7c5X3t0nluvqdyTms8YCYrSPz6E7EYwzvnPe9X5G12R6aGuBBWP
         M4ExUPincqXEqb26DgGnYwLJTmxS93Oiv6J41CzSpMlDhZQwOH12wMhRn9gi3Vk0Xi3U
         EBOrPinBcLjL3Hggvlwcta5+QA0l/r21OnNKp4H+so0gwmST6IKylXyVxZu/g7H2smUh
         KkqL+VdvoGRXCrxmnsmPHPmU5Y6W23HDy4wFaSjBQ3qOp+acuc/HK4fFOwqizht3Hs/y
         h+poNRt5Jywc3DuTNzDDf/NyJKqafW1nKGu6KyFMSTaBb5uB6Jzg9o93WoXURh/0LwPu
         ASOQ==
X-Forwarded-Encrypted: i=1; AL+hErHOCtxwcTh/6E6hD7AmEoz5Kz9XF6035oBNI8J+foanBFAbLCf3DitGoiGxtAqkzfOsfWh8g8KO4dk=@vger.kernel.org
X-Gm-Message-State: AB4q+uESGu7UILAIKY8DRKhHWWrFJ65aa8jnohepWpeDCN0H/EXvM1Dt
	caJJWCD0PK+4w4Clfm8iEa62OYlPNrJn65cLYOC5cjXy3SzD9LMZETjjhaWarg==
X-Gm-Gg: AZFdTZfevr15FXjuLuJ0xbcpJRzyMDTc5TmKOhSDn7OUlmhmixhBi2+C/hb0haSYKgz
	RKvGqGl5zqGXZAv0HeKPUcxNTFrtdpNgacSe8JwaAHp0G7mXclr16O14HPAwPFztlA5m2AfDff5
	ha2hN4OtWw56EokYHliEvFhIJ1qaN+UHxIEhAohK4wAnDSxT2ap8y3Cf7PUV62WOSeawUZ3TcjF
	rxQ77aOyLTRJ8xnrBuOlDgrUjiHyLdMwrZSTMkAkfI5LFrhJzDIh4YFsjM8pnFE0iPqGfbnDDfj
	1S4E4RkFrrs+oLhZ5MMG0FyuGZB9LgUCxbyU4nSWAW2zSFmBftyG86RWPPbTENH3/xnH2zNpQwe
	xlda2cKaCgo+fvUtjuAX3aYdlFEtJNGCF918CALhZO0Sf4xx5FO+UoQCMeZnCxTBBl/UVqpr/Ww
	qSlxMRnAEFmulbS/W9yCoafzuAywbraiCY93qHJLQ8+RjlOCfDHzsfSz1F5oGJ9GsVQt5ZbntzK
	ZWBSUZdVGUd7S+DstGEoBU1qa3WPT1zAi0fS9aHo9I+hctxbBSqiswbt5CWs2fRgAcG5H5dbG7E
	oVrcwyDVnntRoJQGeLe8a4vPrKooIgmxGywnZklCs8Izy9KFbRtfahc46dNWPN4hIuHYeD+jgfC
	VHwl2J7V4pq/amWPnc/I9DV8HWfNjsUuR/aRPMBi+TA==
X-Received: by 2002:a5d:5f51:0:b0:4b3:e5d7:215a with SMTP id ffacd0b85a97d-4f00dbfd874mr23178761f8f.24.1798285823624;
        Sat, 26 Dec 2026 03:50:23 -0800 (PST)
Received: from sashaneftin-pc-GB-BSi5-1135G7.home ([185.175.35.55])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm40490016f8f.27.2026.12.26.03.50.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 03:50:23 -0800 (PST)
From: Sasha Neftin <sashaneftin@gmail.com>
To: johan@kernel.org
Cc: gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org
Subject: [PATCH] USB: serial: cp210x: fix GPIO get_direction return value
Date: Sat, 26 Dec 2026 13:50:20 +0200
Message-ID: <20261226115020.16000-1-sashaneftin@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The get_direction() callback must return 0 for output or 1 for input, but
cp210x returns the masked gpio_input bit. For input pins other than GPIO 0
this is a value greater than 1, which gpiolib rejects with -EBADE.
For example, BIT(2) (4) is returned when GPIO 2 is an input.

Normalise the return value to 0 or 1.

Fixes: c8acfe0aadbe ("USB: serial: cp210x: implement GPIO support for CP2102N")
Signed-off-by: Sasha Neftin <sashaneftin@gmail.com>
---
 drivers/usb/serial/cp210x.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/serial/cp210x.c b/drivers/usb/serial/cp210x.c
index c3f9add98333..615afd2842ca 100644
--- a/drivers/usb/serial/cp210x.c
+++ b/drivers/usb/serial/cp210x.c
@@ -1571,7 +1571,7 @@ static int cp210x_gpio_direction_get(struct gpio_chip *gc, unsigned int gpio)
 	struct usb_serial *serial = gpiochip_get_data(gc);
 	struct cp210x_serial_private *priv = usb_get_serial_data(serial);
 
-	return priv->gpio_input & BIT(gpio);
+	return !!(priv->gpio_input & BIT(gpio));
 }
 
 static int cp210x_gpio_direction_input(struct gpio_chip *gc, unsigned int gpio)
-- 
2.53.0

