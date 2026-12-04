Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343536;
	b=Ro53zdvt3ljXP7Uwzoc8+uYZdeR6C3Cjn+f/C9SpBRMwlY3CzHhd9CUmxN/oJmi5SoX4
	 shcdHMnbehQVED72NvN3C+Qb5CxN8J6D5Ap9pcAXUSVpN+HFn71BNxC+58Gd7tuDII9Wd
	 Ze+c+arfrTp1MRW7ar4JJOdFf6VqLYNnTvxbUV9Ch4MeAuPbbwYZcBPK4GazuhGP25AYT
	 ErsAnLPlFSCJscLwF9llXLwBXE4CrV6btgdf06AEibk43a+Ay5o5FKj4lHYpEjWkVz6cs
	 855IFgbDFpQEg73XIyfLWUgftvO9jyL5lun+jK5NNC2oIbKXG9OAxC+TTtmxhdvoXnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ub+V+suOv6227N+PaSO+MAdAnIzU/IIURpxPASpue4E=;
	b=I2nEgOfcQmpjtbI/JEQE4AUPY+LyJ4YZ4qGE+RLow9Qqw2AcNgXBzo9GSBkve4RDYboQ
	 pkS1bHUCMyRDZqILhR5nz8V/aqd917FkzjyB1UdC4FLUU2RI8UIpAzfmHe2Tk0N8wr37R
	 co95bUbjyl8OE/clyMEtvlUePkC5ROTFlCO/O2n0cdZeDFv1lR+F/zccqhpD+95ecPNua
	 03insEv9nvR8Dwm/xwVW09K9Rn7hauLh/2vMstBFwEVgQFks4W1pS0SBgU9TzHgBt6w+i
	 klwIT+LbVZKh/+aFQ/xiTYE1fRbaw6XSLLKS/OXwsLUawPCud/+t6GdgzFjCd/gAnWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qvRBtS1t;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5B69606A32C
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 00:18:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5B69606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qvRBtS1t
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso815275eec.0
        for <linux-usb@vger.kernel.org>; Thu, 03 Dec 2026 16:18:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796343535; x=1796948335; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ub+V+suOv6227N+PaSO+MAdAnIzU/IIURpxPASpue4E=;
        b=qvRBtS1t7bgAgkAvCawnyFLp8jxpHToikgGS34sqTz+t8epPn2abAwebDjqmo++na+
         dDlh7pCbdCsVE1WYsu6JYWD7qbi6PIDb3BP1zUI4tUtFdGKzh4a7m/n99R1/E4CAPNH1
         XvXrv+PnSe+/dUqFUvbA3EmAr5H/9Ey/UxJDfr68F2RWucT90xE7lFzk37vT3eFkOuUE
         otPzkf5rTfjHAEB01sAcDWl77XpYH2nHV7wiAqe3nGoHosuwlE1LxaWpgUMCj7/wnrlf
         2lrAUB1V58MHseW86niaipJ/TPdO90HOnTvDAkzON2QHLZJv+5HtQQJkfckYxF2Xh5A3
         nZ6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796343535; x=1796948335;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ub+V+suOv6227N+PaSO+MAdAnIzU/IIURpxPASpue4E=;
        b=z5ZZIE/Dsm8zRI7AyYKzKippln9A9qOZp85ID27DkfOfIWxXCCGIrCAsQAWZUhi22S
         Q5Zo8T27t/iYweAaRO6gIP2FyojWN9tWQRw1vTWHpfKUmwBIKhBzz8bbGEX8g5DDWqTk
         veN2zVkb+Pm6TB5FSrj3u7wndp/euSlgC02UNkHdBPYa4F5nEd8ZS/LP7tOUKVRJUokl
         rEj8irnGIkBGN3UZlKHqYfsa4D2p7dUQqq/Z8oW1MZVynBjYt8IRSyqA+rtVxuxPOdS1
         ZmZ2aJMypPtKbGUwj1Iwq8GJoD9eENXOisSStsTbbFOIHzm8QEkiVgjOcKgWmaKqlLwf
         Tq7A==
X-Forwarded-Encrypted: i=1; AL+hErE6ckiPc7dGyxfcLCOhtgY4qOkXlQS96n23cDfVMMgsH+A9rOi+toniMYCBA93ZlSByV8fDmMQO7hY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/CSp+1X2msQSeOurlLV8LZ+i770Jlb9qmChxdPGrnOUSmk8GWY
	o3XJJcXZUSPLb739VRsGN4RaM4ICvs1FNC0BX9DZROJgi4AG2ASIpWqh
X-Gm-Gg: AZFdTZcjyUr05v3PhNd6oHV5gR6kHp9vmgWdcNiFGftQx3RU7DOnLvfdN2bbJssaw4C
	4fBwqrCe6WmRw+6uF4lHe0lvk12zUuZ7FNtcQwMKKX4ULO15cZHBO3v/w17jMw1HbiITXPO5Ofv
	qDujvxJkngx/pD7WQlopeFKOCixN8bfpK/VDCF3y58eDgt7Oe68GfB36ip0mWzd+EnYnylc/4SE
	ZnCjyfVPDqDQKB0cu1QEKJYwWSu69cJzappgUDnJl/EXGP/VsLUvC4HODBCvgc7xO0F1Swpjzm3
	KNv/6UoQFhpv3LNUH1eoWESfKBZjlUsH8ZY9aSEsKBLzXAZRR329ILEQhB4BP0WRn04Vmhi2unc
	xhviZo/TxG/4Gc5z2gRmIZemXSUw+J+gSg46QrTJJKXb1wdSN8B53+G/ydt2lRIx+2D97uz1blo
	uTF5RJ2P83EpZklMBfCOwFLBz5gpn0anpkN39/MrccsTjtAfVtJs0ajvAk1nV9h7l7OeCbKWiN1
	6Rb3aOTcG0F7ewdQMWiU5qt/OUSP+ZQjUob+IXMW5eDuE2MHpd1JHszASRQCGmmyveBYAQWuiLh
	KZeYAPeev3h2mTBlO7bfO2RsyoUnSclHoR1KKSFLzhiK4og0Fu3PHn0JqK3QK7AMBMyv3zGOs9C
	CDQ7z79d9quAuVoQNFwBy1hupeXrM6BeJrZpIckpUK5ka6Vo7p/A=
X-Received: by 2002:a05:7301:2a29:b0:386:b025:1e1e with SMTP id 5a478bee46e88-387521038fbmr467973eec.16.1796343534756;
        Thu, 03 Dec 2026 16:18:54 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm1130836eec.12.2026.12.03.16.18.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:18:54 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com
Subject: [PATCH 8/8] USB: core: quirks: Add RESET_RESUME quirk for MSI Claw
Date: Thu,  3 Dec 2026 16:18:46 -0800
Message-ID: <20261204001846.3801336-9-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261204001846.3801336-1-derekjohn.clark@gmail.com>
References: <20261204001846.3801336-1-derekjohn.clark@gmail.com>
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
2.56.0

