Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644079;
	b=HaXNRM1mC2sho5oq8asv3AA08FsVLlBBBiEsDv20k8n1+ZepBqkpycZLz9eP97TJ72v0
	 IYv1z5CvmjYmQFJDPrK9Idjv5vut1o8176XQkoBV0WYSvRgriBBeUybcA+Pwr2EV5G1RS
	 m3W0hFs3xT2ewsaMzoml5Rjp7jvQT1KkuFqaxlILLlhCZTt//ud9bYfHR1FSJNptEFhPA
	 WB54bweBlGFP5CVP9mogIoX8nEMhRg21Yycye2ZrmktC3J39MliMSl9cVYpEPTG+lBSl9
	 2FnJWL8G4XKBEljNnI3N5i7bVbWtT5VMUeJSERTRuKDjDbqJbZTVdOAdow/K1hNIp+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v+tTF9uuvLV91yIbnOQq5n04Hs5XKcc7xSMO7eIOoIU=;
	b=nAj+JqY5sLfUGFPipS/lMLF+o0zZj0uYfsJGOla7vKO9yoNtplKXYLg9v6fr0/vLr2O2
	 xJq1811E8lHgkn7iM/Xy4qOkExuIaP6u7MB8n8J0vk4P8cNIisIHZ8ZkeiN70W2jD/x85
	 h/5K7nlBvrX5FxJIsiyikA3wN1Z9KEL1uSGBb4vGlBNys+V2l1zQ+Vh44hTG8EUXYkvuq
	 CVI24KMYZpvfX3IlpkuUXr3A50JetggV9up+/ftYvAXvaVAqJ1gfAwiQPZNVb183+ZxS7
	 c8K5jegbZOajH93os+NE2zipxeU0v7HimIi0BNSoYNnRDzQ9eH8cJtj/U0N6igZsvdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="mABR+9F/";
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C2D4606A6A4
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 15:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C2D4606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mABR+9F/
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d60183f9so5653939c88.1
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 07:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798644078; x=1799248878; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v+tTF9uuvLV91yIbnOQq5n04Hs5XKcc7xSMO7eIOoIU=;
        b=mABR+9F/TIZBwix//fBWxDarIeY9Fd1o7oTU0jmmsI1P7MWFXe42gl4SRgluC4Aenr
         8kx/GVCoaE7uRA8xTDuoxWu3GUD7Om7IyhHIGOxSWkfIZPY9PTUO99qMfmZfk+RB1iJs
         8aMMMYXmywwu603jTdfFq249VzfdY1em566oYSTKwmzVL5mtxJSEyGTJ1hw6UPAuoWDp
         z/8ExQo92lXtLGkAGqhQbwRXjY5TOCknydYERr79w8FAX2MAr/Dc+iPnMfcffSvPnMIW
         KLQhQXWtcUhNw6iAZTToXfzs7W9Pnjkgccb+vSp9yiz0tnghFnyvYm54mW9fH7g7NIXq
         papA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798644078; x=1799248878;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v+tTF9uuvLV91yIbnOQq5n04Hs5XKcc7xSMO7eIOoIU=;
        b=sSOd9rMl1pKFjchukbGU6f7cxNWyVLmYUELwUksTnw0e1ap377ehVccIqYuIHkXEvQ
         hSVhatOHFHRplWQTez3BNDBv+nW2eGhvpC1JBRl0GepMfXu9wzCu//uIm05yTVKBpeKt
         1slPifQShfB6isRtN7qt3P7g/OSVJZSkdcoajZAMVjcLQdgDLu2dm+B/opI66WRt0GH7
         z7a2mkeImNV1PhsI+5+iMbi7o6Lit7qWZhKkKr9drMMpa0aA6guiEHzEQ95eULE1ZGiG
         XiShaD1Iu4WB73926XJh8yqmYCvQaLnxN6EzRjkEHSyA4aTLtgMYalNaOoR5vFHDOurs
         qnmw==
X-Forwarded-Encrypted: i=1; AL+hErEL6omC4/SUHG2K5uLmxFE81C/3WpzxuGEFhQ6/2ogalKdap4xLaSnMMEJFqQpDYeEyEPfyH42iFPI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE54+e0lJofzW6CzhigpAxlPAZsiDcQ2TK6231Nl3YCRfej3ilw
	trcv4WZALdHSgjEONkAGBwiiKUQ/bo18CtW/fBklBAMCA7TCdp4A61y2
X-Gm-Gg: AZFdTZeNbzFzRoYCvmaUzpB17yP9KEGhjI1H01saIlQvJmYpmULRBHKqGCMsvQYM64L
	FXQD7agM5bSJL//oZfJTtqdeM0k6mwqeL8dSD35lAzk27wPxW3rxGLcm6psXj2AuWIvY5I+OJF/
	BEeQUdkT54oRfH8h0blmwYjFpIjWH5s1eJ3YAc61qFFCgbAQRAMhB3jDw0ObrH0hi4UBAvOOPhT
	DpIP8Tqu02pyvA3m6goMClST23fZv5sw8e28goUr1JsGdFmbxmSwpSfbQU0IlwF1pbM9giXspHB
	WkwsVs4z9AKo2T09Ndr2j+w1xP5khJsaJ/ElXSDx1GGyV/4xc2oyrE8NhNAAh4fORiafXDPaWQB
	vpfITXgzb61fGnNP+zZ9Frl9S0OM5U9OWVAxCIoUFCqsS2U+ZGGt9/Nci5/BsIyKtZlH08MmudP
	23pMvtbRQ+ms697VDSnBAgSdeHBHq9oTNmvUTtLwlSx64pHydB1OnULdWqfhE4nnymaIsyPfYaA
	MoDW3cWI1RFV+FVwVhb1ffdms0ylmGWqOhgPRGMXjZpRKZSSADtZBALmT8fvsnrFIc+TWUWpZ5F
	PJ2dCPZnO09ZYfQ6j2oMIaBdsmbxOhH2AaSNhrr5Wc7DDRWB8tn5xA7u2mOja99cIdn7XN2/xCC
	Dz0tqOS7M6PjNz3lA
X-Received: by 2002:a05:7300:7312:b0:387:217d:98d with SMTP id 5a478bee46e88-38b2795968bmr37729005eec.32.1798644078321;
        Wed, 30 Dec 2026 07:21:18 -0800 (PST)
Received: from localhost.localdomain (144.34.141.108.16clouds.com. [144.34.141.108])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm127962990eec.24.2026.12.30.07.21.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:21:18 -0800 (PST)
From: Yuanye Ma <yuanye.ma20@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Johan Hovold <johan@kernel.org>,
	linux-usb@vger.kernel.org,
	syzbot+eb269880649b099d5a49@syzkaller.appspotmail.com
Subject: [PATCH v2] USB: idmouse: skip image validation after failed readout
Date: Wed, 30 Dec 2026 23:21:10 +0800
Message-ID: <20261230152110.72847-1-yuanye.ma20@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230150312.70417-1-yuanye.ma20@gmail.com>
References: <20261230150312.70417-1-yuanye.ma20@gmail.com>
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

idmouse_create_image() breaks out of its bulk read loop when a transfer
fails or a signal is pending, leaving most of bulk_in_buffer
uninitialized. The image validation that follows runs regardless and
reads the border bytes of the incomplete buffer, which is a use of
uninitialized memory.

Only validate the image when the readout completed, and otherwise fall
through to the device reset with the error preserved. This also gives
userspace the proper errno instead of a possibly bogus -EAGAIN.

Fixes: 4244f72436ab ("[PATCH] USB: upgrade of the idmouse driver")
Reported-by: syzbot+eb269880649b099d5a49@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=eb269880649b099d5a49
Signed-off-by: Yuanye Ma <yuanye.ma20@gmail.com>
---
Changes since v1:
- add Fixes tag pointing to the commit that introduced the
  read-fallthrough-to-validation structure, as suggested in review

 drivers/usb/misc/idmouse.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/misc/idmouse.c b/drivers/usb/misc/idmouse.c
index 3e37adf2bb57..4a69bd59a8e4 100644
--- a/drivers/usb/misc/idmouse.c
+++ b/drivers/usb/misc/idmouse.c
@@ -178,6 +178,10 @@ static int idmouse_create_image(struct usb_idmouse *dev)
 		bytes_read += bulk_read;
 	}
 
+	/* only validate the image if the readout completed */
+	if (result < 0)
+		goto reset;
+
 	/* check for valid image */
 	/* right border should be black (0x00) */
 	for (bytes_read = sizeof(HEADER)-1 + WIDTH-1; bytes_read < IMGSIZE; bytes_read += WIDTH)
-- 
2.98.0

