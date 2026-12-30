Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798664016;
	b=jiTKhH8c5QpEWz84Jd0hqT/QzoAmp1xy+/f8M6kD95hgZTm7JPD0KpT3NT1EilGwbrNc
	 aWY8czBVLoPfbzQUtgq9wI0AchdFRFZGJOiRt2aPpAKLhsLcy+P1XdEuSNLDKBztOkfER
	 tWPj4VhA3PuhtEuokjjxxtAsHZdPVx9p63LUp0rrJ7uO1Ns3+B04IblzVa5wjjam8AD6d
	 YA0cUZAHgUuaZooRWEEscLiFCiKjV+eSRMD2VHeSf7B7TsmMsI9y3NJY1/cFqGwaBdSnG
	 AHGg4Jd23eE2rUdB0ad8jqjfP9/aYhC3c7nsVfB9MMySWsxzj0QptpnTWRSLwsFFACQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798664016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=NhfVJ+1aefGxYMPmNLZsm/acbuN6nctDzGHQ7e2GSO8=;
	b=TXyFNLQOh0ffBVISiCQch8254ncXcrud2HkevWRdlXt17JKioyGNjmeC8LsftAoXWsDV
	 hmco2kKWYz48xJD9td5E8lK7jb5W99jb0rHPREyyeFDpwiN2/km/vqWdSipOUXj50aTZL
	 u1NtGI5VTxo0246eES7vjRgcY735N8bzsPah5fX323IBFRXZustyMXupEJyqPgqoaFg0K
	 47WWtt5+82/qnMg3l6XM2I4HoVCBz/ItfPlyOt4ZNZlQSAlM8BMtzwY8huqseCDT5oDsz
	 V4cmTlXROdLMmhNaYOphpJQM14RKYmepnbEtW988l6HFy8mIjdUrk/2OYEyJ+rCXYmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YFWX8AsY;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 868FB606A686
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 20:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 868FB606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YFWX8AsY
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-9528b562a48so891490585a.1
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 12:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798664014; x=1799268814; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NhfVJ+1aefGxYMPmNLZsm/acbuN6nctDzGHQ7e2GSO8=;
        b=YFWX8AsYFaFhoATujNbkV4CS86r0C2s6dkBcSrT2ECAFwbYN+byXSnWdDc+anEFCes
         rtJHNzpE9vIbegt5FfUyVbM3M7COdh/SeZWhtPglr9dCvsSJ1Im9AN02sysU+P80MfAA
         3icauKpTbZuBPl9vUj1SEGgszkN//8kzMdIbr8NC/dqyYoBzRgHoaNpfrZK85z9Aayo+
         HLPBwWc2vs2a5y0BmBLAej+FtQLp7s+SGb+Y8Lqj/LdwHc4vL3AcBMhE0MXIr9+ZYdpA
         w+c0MeR8VapfVljx+ju1p6Ceuwpizvw9WDIrl/NdaUXaD1D5K1edFVvuayJaqZRFwBSd
         5Pcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798664014; x=1799268814;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=NhfVJ+1aefGxYMPmNLZsm/acbuN6nctDzGHQ7e2GSO8=;
        b=qckY/BDpTHVMOSEXsBhOuJ81pPgMOCFJcRBpHXYQIkn46J3E505+xukeo18PeGe4I9
         T141mmiPXxv5L6BrFGV5HLA5b/oCFfzBWKB7bl3XFa/yrXLJZAZL/94k01z6maLvmCQa
         WmisQF/n3I8sXy+c6RaJ0h4t8Ld93xnmWKCC36aSXWrcvY9JWS6zqxFeIdJQ30nsfmNz
         yzXbvReEwiXXK97tAu41cXKSK6tVAIYxc6m7+KG7hGPgzQ1VsxxMJXvOPnjrhld9nC7U
         s+zeWCXjGRFAtVbdO0hkYpPkEi4JUpJhAZd4St/2HAnNfYjajeSYrlcsffCQCX6K1/lG
         jCnA==
X-Gm-Message-State: AB4q+uHcT7cDZCHe18uDGtvRUiEBIZt30etXpSswwWEdRyP7srV++oco
	wKFynNHdnlJN5rZlwZjybHZDj9/h2661vuCzJBnWanDd+0SDApSZ0XlT
X-Gm-Gg: AZFdTZe31cziE08Adt6Pctodncy0bQCX9I6REfhQ0HtnoYY1Xt9k/KRzttJBY/BvKLG
	eM4+RX40aHlfyuPzE2MtY2mNpYoq5/F83AHvM32nUJY8WO731xDMi3E4vek6CMom561jfaD18Yk
	r2rCozF3IY9mpyPCTxCpUBHasHQtq+3ScZ+M8fbL3kZqBk/MfFgFF8jPkAxmnodzv7hK7QiC0Z4
	wsdBNEC5xNKKuMZgpUHzsCNco1Ud7deicnFMtGJ0i5AHpIsDwp9kbiyowtSrHjuEqDbBN2kMHe1
	bbnfNfHlOycYSSNTRp9uEgZ6S2fKvZjliN5Aic6BVaGlomxLfb7yzClSyiLhzr2YzeghiFC/ron
	TBdENQPoTZ/NJips2cuAFp61R0l2GgMkLrklfcQnsOkYPnR9TRydS9andv62rWke7CpZapr51p9
	WZP9Y/fKyj2WGcrqktZyeNsKdTzKk/s4NLRgLO14SK3oMf8pDw+dUNmgTxSzMYEwo2VlAZgbKHb
	kjw7kafhea4gyWoU0Si4DMRFQ+p883cFShlGjXWQdpoAUInMEsQQGHINFTW4sb2pr3jsD1n5ucZ
	Rk+mB5m7Flz3+QmiPI62Jfe5ySbyLIDti8uBMWU0ZwAfgiIHrEyaEATBgCeDgow+0CXh4SOFRnW
	bvkE=
X-Received: by 2002:a05:620a:a70f:b0:94c:9a22:7339 with SMTP id af79cd13be357-9562c9bb85emr3852756485a.82.1798664014476;
        Wed, 30 Dec 2026 12:53:34 -0800 (PST)
Received: from localhost ([72.53.202.194])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfafaadbsm2701692085a.30.2026.12.30.12.53.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 12:53:34 -0800 (PST)
From: Felix Huang <akafelixab@gmail.com>
Date: Wed, 30 Dec 2026 15:53:40 -0500
Subject: [PATCH] usb: gadget: uvc: validate dwFrameInterval count against
 bLength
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
Message-Id: <20261230-uvc-dwframeinterval-count-check-v1-1-727088922b8c@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNyw6CMBBA0V8hs3aS0iJGf8W4aIdBxkcxfWlC+
 HeqLs/m3gUiB+EIp2aBwEWizL6i3TVAk/VXRhmqQSvdt9oozIVweI/BPll84lDsA2nOPiFNTHc
 kd9i73pqjUR3UyivwKJ/f4Xz5O2Z3Y0rfLKzrBjzZLWGDAAAA
X-Change-ID: 20261230-uvc-dwframeinterval-count-check-cb75b6a39304
To: Neill Kapron <nkapron@google.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Felipe Balbi <balbi@ti.com>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Andrzej Pietrasiewicz <andrzej.p@samsung.com>
Cc: linux-usb@vger.kernel.org, Felix Huang <akafelixab@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798664023; l=1992;
 i=akafelixab@gmail.com; s=20261128; h=from:subject:message-id;
 bh=unUKSmain6MNlEwFZH8HMpPTTRpmqHzAOc82dETh8F4=;
 b=ZvnG4BUFl+SuTiytgMBBew0T1qkGOx5LCm5/c4HYtZJgeL9IqPNW0wcx13B223CFwJlIhMxfJ
 4pP9srucFOABkDPPX58x+WAB8076EZ1yB6IR/M94CFUCDNkK1IELx9h
X-Developer-Key: i=akafelixab@gmail.com; a=ed25519;
 pk=Axl3BM1UWa+m0/AWcEhRIdIk/WY9FnY4wZkyQn64uVY=

A frame descriptor is 26 + 4 * n bytes, so passing 58 or more entries
to uvcg_frame_dw_frame_interval_store() wraps bLength (1 byte) when
__uvcg_fill_strm() fills the descriptor and breaks host parsing.

Check the descriptor size against bLength before allocating, using
UVC_DT_FRAME_*_SIZE() like uvcg_extension_check_size(). Rejected
writes leave the previous value intact.

Tested on QEMU with dummy_hcd: 57 intervals succeed; 58 used to pass
and now fail with -EINVAL, keeping the old 57.

Fixes: 46919a23ee87 ("usb: gadget: uvc: configfs support in uvc function")

Signed-off-by: Felix Huang <akafelixab@gmail.com>
---
 drivers/usb/gadget/function/uvc_configfs.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/usb/gadget/function/uvc_configfs.c b/drivers/usb/gadget/function/uvc_configfs.c
index 8a54a227a770..94177590ff70 100644
--- a/drivers/usb/gadget/function/uvc_configfs.c
+++ b/drivers/usb/gadget/function/uvc_configfs.c
@@ -1959,6 +1959,7 @@ static ssize_t uvcg_frame_dw_frame_interval_store(struct config_item *item,
 	struct f_uvc_opts *opts;
 	struct config_item *opts_item;
 	struct uvcg_format *fmt;
+	unsigned int size;
 	int ret = 0, n = 0;
 	u32 *frm_intrv, *tmp;
 
@@ -1976,6 +1977,19 @@ static ssize_t uvcg_frame_dw_frame_interval_store(struct config_item *item,
 	if (ret)
 		goto end;
 
+	if (fmt->type == UVCG_UNCOMPRESSED)
+		size = UVC_DT_FRAME_UNCOMPRESSED_SIZE(n);
+	else if (fmt->type == UVCG_MJPEG)
+		size = UVC_DT_FRAME_MJPEG_SIZE(n);
+	else
+		size = UVC_DT_FRAME_FRAMEBASED_SIZE(n);
+
+	if (size > 255) {
+		pr_warn("uvc: %d frame intervals do not fit into bLength\n", n);
+		ret = -EINVAL;
+		goto end;
+	}
+
 	tmp = frm_intrv = kzalloc_objs(u32, n);
 	if (!frm_intrv) {
 		ret = -ENOMEM;

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-uvc-dwframeinterval-count-check-cb75b6a39304

Best regards,
--  
Felix Huang <akafelixab@gmail.com>

