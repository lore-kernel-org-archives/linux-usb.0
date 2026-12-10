Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861858;
	b=UTvibkD89bILfaAJ4cENzcbBqzyYsPpJ5w4MCw/7uZiGTD+LcpgKh548/2XsuvejuFuG
	 OQbHlOHEAmtYJ7rLAaY4jbssU6fcjGDMoT9y5OgN/50SWaOBltcNT9+jNg/JWztI1SgAY
	 vFrpID71JmxKPE6BQDQfh1h9kP8obe8/YsrgsVDc1MpVn3JlAQsghHKoNSp0lK/avQFil
	 0/Bhf0gDm8m/jdD53rKqjSWZDM869hNVRNKxSZF6hAdWm5ZZFSpbhIftuxAE3io0picyX
	 eIGbfb8H0RKnuTsm9nMyRaocWgPvSS8NdsjkYstyoTGFoUzDO8TytMM4bC6XL+sSQOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pUvV00U1d8KeMputt9rn9zRK6cETmiYoD+pCNkQoEqU=;
	b=2RlvN0OmgcAbYoxxA8V+ghEECxi9cP9hc1f89f/HZU4mQtU3ZoQxM++90i+gLJCflg1E
	 Ovwi6P+IoYpe84AbbM4rVkQjAnWEYjW+sGv/ouz2XZ5RmqeHXaEzzWR0+6GIEHmBgBrxF
	 EllDndSvhG1lsFYkG2qCV6rV18+u/Yes2Xb/VaKxt+siZUnFK0bHn5cLs0/1hOye3mpCy
	 ies5EHSTFgLE6TjsVkNdfl8usqtP1aXggzh+mBqzWa+Ie+AhrrFoQwrBVdrdSjftRWE1F
	 Le6ELNZonh/rfBCMfaP7Q63IR497WEdir5J+DetT24XDzGiVpNErszn1B33ljYLD8Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G4eIBgsm;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B85D1606A323
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 00:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B85D1606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G4eIBgsm
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38431138772so2355057eec.1
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 16:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861857; x=1797466657; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pUvV00U1d8KeMputt9rn9zRK6cETmiYoD+pCNkQoEqU=;
        b=G4eIBgsmXXWV1ecEyz4kfUPomctDA5zUl0h+lFOLnu77HPCQFzRVro094BX6ngxBWm
         iRfwPrTY1o81s1m3iwVn9qyshoNlfTK35vI2+1SXzwAfhIq8FNyo8N5XpuuhzsjU/JxP
         C+Dq20tbkzVay51tJvjAhsPZbxcHVAV+PiRAqiHjBEVnVSoFSSdGgMJN+94yNvjxYzik
         6hXFXDZzyv8l56kR9ekBGIIksLhI0DH+L1+pJclTQTU1cCcgFSDBRdYFkb0IyFMBLG0D
         FZOGp95Tv/q3Q9r/cRKSwQbKcaDlrffPMUVW+YrbTtDyrx3Z0OTT/Oo7kpWHQAdZ3w/u
         yeEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861857; x=1797466657;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pUvV00U1d8KeMputt9rn9zRK6cETmiYoD+pCNkQoEqU=;
        b=LEEWBXX6g5a0aFFOZQ5TH0Yru8kmq4TbAB2T7lvuK5aXhsxuqyQvnKeE/SPPEr90Wr
         Io/pfYtcP8tcYyX8u+KrwrSZyjTqhM5WdhRGH8D+Bhw5TiSiCtj6pLn6bILr+p+b7yoo
         +3B9m2pZz9yWArXx3DctCPwT5s/m6eK0+eJ4Z4EZk+c+CW/k1+8JKZ1qQMSVY7rugz2S
         2jfObDoXY0axHFNbAd3k860y1pz7P6Nhk6EU7RhPgRICDdBeyTFAjgNa+jTK08T9bcJ0
         XXy1oswGvD+SfGoT4s7qB3xv+bgfZLzENPoCyKVnwlLi1gBbWQptL8/01O10NrkWBrR7
         JLKg==
X-Forwarded-Encrypted: i=1; AL+hErFHZHfKKQ8fCO5Slp/lSySXKR05l+qofuFer9IIoOP9SChxHTpzuvR2+ySIzy6XylgwVz6sCZCCYK8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkGeWyl0d/kXRsEBJZa/CEJKU1WwUKOJKNCocbyvwP8j9vOEL5
	+q/g521KmNtfBQw2SFiR/AwukjZ2ZSWQcXW22YHj/y4zQuF07pC8CBiw
X-Gm-Gg: AZFdTZeRSE4Z2LmtOhaoF5eSdQ98AmLE/uD1gdfBm9KwiWGKVGYQsk2J4+wxS1UnrF2
	xjUDJ0IFFwE+NWSsNntIZhwtsmTw0QbdMSIVZnu66FWQTyqAB7w63I1svLgufRZPOiNXUE10VY7
	s/bnDCa0EcpDUeiRwjLyG8SCvmPQEG2SCYggYL8AqAOyrrbOzre1uWz0vWQbtzYjhLM6A/3F2Pp
	EmpUAkRhvUGlmEpcEcJzuxRXzv95XJpIH26p3erXzrtk9e69XEvqcPfMa2a1eNCI2fpW8/0BAnX
	uAVidGW7pXvm9Qx6CyR+p9HIuISak9AxYI5i1TkTopzapNaDj6yTz41vBExLmC7pjVYdfh5PQDk
	QuUM+SwDNMyZpPD+ofxwoBk1hQr5wb8H8L3obfTjBS3lg95lfQlywUiRod37RrMo4VJMqCCYB1F
	jb4ktuwfUl1w4KRpkbjOKXmD0nd+9vQSPPfXm5DlNnzxqjD+xzGlKT4QfkPGhbGo76PI6sqDsL6
	0c3mf+MEepdtI/dAfEL0o/rcaLlTTitrKnpYgLzISfAW5T9Cbso5ujChW3vxz+5k9skS2vD2ehn
	RUcQfszv7CCeH9b/YhA/ZB9Uozm2zx+i1+DTBqGPapU+MGZC1g7ANmqtp5saFi82k7el/yjrvpr
	1saBIDgAjRgI/TB9fZgNIEB+QAKrALQ==
X-Received: by 2002:a05:693c:839b:20b0:387:312c:1d5f with SMTP id 5a478bee46e88-389bc5fbfbemr4465615eec.21.1796861856652;
        Wed, 09 Dec 2026 16:17:36 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befeb416sm15328572eec.29.2026.12.09.16.17.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:17:36 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com
Subject: [PATCH v2 8/9] USB: core: quirks: Add RESET_RESUME quirk for MSI Claw
Date: Wed,  9 Dec 2026 16:17:27 -0800
Message-ID: <61d1b83407526d42fdb19d6bd3ab7183422cd7e3.1796595081.git.derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796595081.git.derekjohn.clark@gmail.com>
References: <cover.1796595081.git.derekjohn.clark@gmail.com>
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

The Claw does not come back after a system resume and rebinding the HID
driver does not recover it. Resetting the usb_device does, so add
USB_QUIRK_RESET_RESUME for the four product IDs.

The quirk is device-wide. In xinput mode xpad holds a vendor-specific
interface with no reset_resume, so the core unbinds and rebinds it on
each resume and runtime suspend is refused.

Tested on a Claw A8 with usbcore.quirks=0db0:1902:b before the entry
went into the table.

Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/usb/core/quirks.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/usb/core/quirks.c b/drivers/usb/core/quirks.c
index a4bcbe9c913c..c0852582fa49 100644
--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -469,6 +469,12 @@ static const struct usb_device_id usb_quirk_list[] = {
 	{ USB_DEVICE(0x0c45, 0x7056), .driver_info =
 			USB_QUIRK_IGNORE_REMOTE_WAKEUP },
 
+	/* MSI Claw does not restore its USB state on resume */
+	{ USB_DEVICE(0x0db0, 0x1901), .driver_info = USB_QUIRK_RESET_RESUME },
+	{ USB_DEVICE(0x0db0, 0x1902), .driver_info = USB_QUIRK_RESET_RESUME },
+	{ USB_DEVICE(0x0db0, 0x1903), .driver_info = USB_QUIRK_RESET_RESUME },
+	{ USB_DEVICE(0x0db0, 0x1904), .driver_info = USB_QUIRK_RESET_RESUME },
+
 	/* Elgato 4K X - BOS descriptor fetch hangs at SuperSpeed Plus */
 	{ USB_DEVICE(0x0fd9, 0x009b), .driver_info = USB_QUIRK_NO_BOS },
 
-- 
2.56.1

