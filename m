Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525121;
	b=GpmckXBEtFbIGcPBdbYVTysRt5Jh5m9kO83AbieoG0SScgpHLkvzaE+4OVr9Ao0sYXJS
	 XamyXnnliOZtwrsSbWnG//twAnqZL3t2+SecwdpdLmQs7nid0AnOMMdSrga24Opcw9fjS
	 N+QWs5T6JAR0jA/Tj4C5IkgW0oUYT/fJznLCI1w6ti2+DOeb9bXsjaCRi3AWEu/ZuvIgf
	 c9i6PkOgRiNZREj7q+sFw6HT5L1EK1Yz+6S/KG2YnQwab4WlDbe73ONd8Y7AkmgWrv8VO
	 8XCqU9HpZVgYtC1ewTz+ef9jVEoHE4XidMReugZK4r1bCcgzogH8UcjZcyse40e9MsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=X2dzzzoD+NBuGl2nOWNwv+j3jERTsd1W1uPaOEw9BIo=;
	b=mR6SKrlgGrDrdwSe9h4AHYhGb/91c9fZWUGlKs5ShmfZbYP5008oGzKs8e3/ljuQNetk
	 yE0IzfzLGQOLWl3+538jWE0zUDbnWdCdZ/QAGHOyoVTQ00o5xKUld8jlljcKIjY8jDjrt
	 5LSIi4oRH9MT4B3AyNwjulPigwItOlG5gS0x5osQKreO3EH6OeqpRZymt+xPZqqfSNTrm
	 vIHOi9bTJPWSd1Scx1N5jl7FCRchXTjRkqbHbGQgVQrdcpMBdyFy4ZGG58Nqzj8mAdyff
	 2CwM/5A7POV5FD/D/S6zzzD+mz1P+AXeGLZupv/dbO/fItdBPb4NzWUH0wkSw5g946Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0azxdMMy;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B52D606A33B
	for <linux-usb@vger.kernel.org>; Sun,  6 Dec 2026 02:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B52D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0azxdMMy
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38747f42472so3614888eec.0
        for <linux-usb@vger.kernel.org>; Sat, 05 Dec 2026 18:45:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796525121; x=1797129921; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X2dzzzoD+NBuGl2nOWNwv+j3jERTsd1W1uPaOEw9BIo=;
        b=0azxdMMyMx5U5tyitKRdFRDqVNG3wOTQ0YnNVq7RcxNMJR+Rx4SRQ5Z4SApPytHjkm
         5U+6ePFz6S74r9A+G/Kjs52wONlxZVr6awqWaJBJwaKKC6PJaLBFzUg7EyNa+BkJ8Q62
         Z5xpQQOJ+cWelRaCEtgs7CsSNCQviy8mSJKW/qISsGiaDK+Kg3GCefNbPzVrOl+V2Nl9
         1AThxwpQxTcoTX9qCQD+M21i/WJ67pFP1WIqqDNNNHoJ2h5QwLXKNPK6+0JKiin8gK6K
         WdpVA62CkNDVg5L/kX4Sublhrc6UcZiyqvhmWn/8UBlfwZzcCpgN9jRHgX5TlZseBlR8
         CwYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525121; x=1797129921;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X2dzzzoD+NBuGl2nOWNwv+j3jERTsd1W1uPaOEw9BIo=;
        b=pkhEVfk6hqS/heH3eskK9v8+VoY/6KNGxG4VZl9vtVk4RPCQ7f9Ep5xKj4hZdyBEk1
         VEPBJbII37PVsDnZn8l0V6es3+0dIAyu7zDI+KARJ/q7hgcP/vTK3FgiCl9jW+uOBtNj
         vVHqItJKR2HenwR1JXFyuQJ4yrYjZfiHYX//sqHd6qPZl+oLC50vfx7+rIeElYBkQdtj
         qDLvscDZEK5J50ByUduSpUYRDeGqbq5su2hX7IdPsgJJCpKSdRAq85RefunE6hkVHpqb
         YnctXAOF+UJ4d0bkS1YJQXcLl4EwfPCBDoei0QNYx5R1xRFzrBNRIF78f/aOmq0J6jds
         884Q==
X-Gm-Message-State: AB4q+uFGaC+CXBvAhm65TcLB7b5kmPTRlmt8XPpgP1sjB36OBsSumFKg
	H+pa9mn8RfK4ZjqZVM8OCk6g/qBv3KhhVlhHTmtdNDG3rj/cDkyb8ade
X-Gm-Gg: AZFdTZe12MWgCm53cVjDDzGLGFhfQLnGrdz868zvQZznSJaetRzzwu+RV/D2V2C0lsy
	eYsbTUWpZPmAGaCAeUGX6+Ms6hEsCJwIggr0sCqBiTC0DtB128sA1xMFpkQp1tBhDgBZ+fwITUq
	iVsC9BkRHRtunKKWmcy2wV376vmW/QhL3yABUyGu1QInpoPFK1ttKT2BzprQmJQnnUY46vMBjsD
	MiChctpa4T5vxZjVu/QpzpszsZob/WI3MMOom8M5kDpy4ML3vEzynd4XYMIi96xriDJZh/X0YID
	dBuZ0FO1Mcn9VU8825iAS48bu0Z9WE+Ej2KxbMlGKMveMU+LKCn9sfKnS8/0YCsJZJ130GWDHU0
	+9NiY096orQTuNM8NQb1VvX8DiPE+KZiArVQVKUhcN9jxNh3Aq0dtDL+FTQsz4FZIEhZIhdfZng
	lxBd0/lfo4Irssb/o5BBZyVnJDUBbpasUIi8OEoBlP3WOXHcKHNdYbHEWchVoY2uOZYmyTdyV/h
	VrTZBoWDXGd7wcgrqz1VjpgMstS+ev7rz1dff3cJM9NpJFhimBRgO/DluufQthhkmLJA6nF5vI9
	AHe0C0UETnzCiOoHwujMjbYZcpWPinnPVrvEYeB9MmS/hCj6+iujhXdUMm8OOHOOSJxyomS2E0b
	RUWWpxJ4PpywFrO1P+Yqi2XhC5EFL3nohWjbZFZZ582dus9eaP0IDTFGGQ/ExcngbTDjhWc3/4+
	/P3w==
X-Received: by 2002:a05:7300:e116:b0:386:b429:fe0 with SMTP id 5a478bee46e88-387521656bcmr7280066eec.16.1796525120684;
        Sat, 05 Dec 2026 18:45:20 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm25637026eec.8.2026.12.05.18.45.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:45:20 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Bastien Nocera <hadess@hadess.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 10/12] usb: apple-mfi-fastcharge: Name the vendor power request
Date: Sat,  5 Dec 2026 18:44:54 -0800
Message-ID: <ec9b7eaea4b9a1e087838900e2428950d09917b2.1796524906.git.rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796524906.git.rosenp@gmail.com>
References: <cover.1796524906.git.rosenp@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace the bare 0x40 request code with APPLE_MFI_REQ_SET_CURRENT.
This also removes the inline comment, which used a non-ASCII hyphen
(U+2010).

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/usb/misc/apple-mfi-fastcharge.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/misc/apple-mfi-fastcharge.c b/drivers/usb/misc/apple-mfi-fastcharge.c
index 83009b601da1..71dcf5f0bdc4 100644
--- a/drivers/usb/misc/apple-mfi-fastcharge.c
+++ b/drivers/usb/misc/apple-mfi-fastcharge.c
@@ -21,6 +21,9 @@ MODULE_LICENSE("GPL");
 
 #define APPLE_VENDOR_ID			0x05ac	/* Apple */
 
+/* Vendor-defined request that sets the current the device may draw */
+#define APPLE_MFI_REQ_SET_CURRENT	0x40
+
 /* The product ID is defined as starting with 0x12nn, as per the
  * "Choosing an Apple Device USB Configuration" section in
  * release R9 (2012) of the "MFi Accessory Hardware Specification"
@@ -54,7 +57,7 @@ static int apple_mfi_fc_send_current(struct mfi_device *mfi, int current_ma)
 	int retval;
 
 	retval = usb_control_msg(mfi->udev, usb_sndctrlpipe(mfi->udev, 0),
-				 0x40, /* Vendor‐defined power request */
+				 APPLE_MFI_REQ_SET_CURRENT,
 				 USB_DIR_OUT | USB_TYPE_VENDOR | USB_RECIP_DEVICE,
 				 current_ma, /* wValue, current offset */
 				 current_ma, /* wIndex, current offset */
-- 
2.56.1

