Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417522;
	b=lcXXigfJCGX2PUPydNE9MBNIOI9Ny73w9XJ6set5WrxWFFAp+bhpE+oIyxiZNiyiRQgX
	 xGsVbRamD3beVr5QpOddc8f/HPT12d5ct97ROZ0H++IuAeQTw9NhNRS/2AdJL7UQ3Q+21
	 Uy3vEn6OR60a3XzbJRKLCbMHrvv8/x4qrmdmfACNHeuC4MrsN2DECYZdLBFuq+5Qopif1
	 uhE8JXSgh2Y1yuPkAq8nBNnH4hJGLqRUIDbhnZkL4cbPzmLj3/+qUM6m457P3st7/vgJ5
	 SPVW6RPq7Zh/AVt2jatYiajo9yv5cKd0VZ+jhzkwISZXVZxDLmjWLWTR3DgiFS2HsCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=CKqdSK1ma0cssLxo7AC15Q7SA0E+531Y27eEQYI+kK4=;
	b=WDTckct6xUFNzioRqBxytkSAZSil9FZBAB7D+EZ7yUdnXRrMbD3ktZXLUBRJwtdUiInq
	 h64ijtlE2H+CqmA4m93xiVTGtDgpYi49KJ5mXh7C087jAv652tBC8Yb/qAL0lzxFiuvwZ
	 woZO1RjpzNp6uPTtAbQHs8+J3zQsykU/OuF2AeU+kWnDXjmMi9rzc2QcjTTK1kuEOhGKJ
	 nl6jKYySa2GRcIxex8BCqP527CNblMdIoqiqLcCHYcYK0aCPpGdyAStyy0xfmQ4vHt7sU
	 qTNwA7fXrRP5O2bAI0A9ydUXZ2inDSYunqYBhmI6EafdkEzf/VnAXWaXg2OP5I77NHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G3rZbbby;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED8A3606A684
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 20:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED8A3606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G3rZbbby
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a0f79047so2353333eec.1
        for <linux-usb@vger.kernel.org>; Fri, 04 Dec 2026 12:52:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796417521; x=1797022321; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CKqdSK1ma0cssLxo7AC15Q7SA0E+531Y27eEQYI+kK4=;
        b=G3rZbbbyoEc29JHbNSLsmPdrgGFzGRExRbLKNopTIFL7KT7UEB0kzN0mDdCGzltayN
         /v5hGOzwbcrIXOKGgqVqVE5n1tvE9UvTrDB0WWM7NIHL7s00YbbkxsynWmRpGFglTbDc
         eG2xW/6A/krBxlYkKq1Yb3JS7ojRiTlTm9LWroyL+dqSqFM7dpTXW+YFNQSnz8CFZMUQ
         faZewudtyD3yoHKG/A7imAkVou7oiatCfRwJQlFvcvxFm4BaQvFtjbOcrVj2eUJJRthu
         IG4Q3vLq80fAqytgN5ZRn8e1dYIDWL2rBEEAD++/Ij4YcOrOG5bwwvEfTDPIQO93N0ek
         cBmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417521; x=1797022321;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CKqdSK1ma0cssLxo7AC15Q7SA0E+531Y27eEQYI+kK4=;
        b=CTsPi0UU6rXQJhEEoo9/GJtPNN4mFsz4rM1LP1dS9yW7dYHxJy/OG35H1tyaCVJzzA
         fdvq4zEioXiwiyeuNrxvicSQFtOlQ84gAdm4uKic5bzqI8O0nFDKY4HfQso3sa7aYgXT
         tVh1KN6wtOM3mzfKX2QD037JwkXAnM8aIiyHdnR/1ekYlPNeFbsEN2N48SBaTQ9xtk69
         4vguEAo063gQE4y9QVEnS3Erly2GSgydve54BPekbibLVlihjmMSdB+8wmZ7Pcsr0lda
         3aHsrjV/NNJlDmPWqwz657vfiZOXyaAlFn1D0lCVcx0NV7bQjSN7vGnsnNzyYdWGDGFY
         8evA==
X-Forwarded-Encrypted: i=1; AL+hErGIJ5d2qCZQkny3PMZYtHk9vA2/84f9V1vqBCS9M4deJwDHrUypEi+eBQsn+X1ZA3tQRDSlxAc7yPM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8KNBD9S+1b4NfiyvTorRlBRtfPAmkcOpRBrvLDI7XvtTo8Imn
	9xH2LgBLcUd9fAWAb0igDx3icE1QAzya1x77JG4sYtlB6blVvo8PelHMfdTMxDglxwDobUb30IL
	Eag==
X-Received: from dybnj2.prod.google.com ([2002:a05:7300:d082:b0:386:a9a2:8073])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:f797:b0:386:636f:c25e
 with SMTP id 5a478bee46e88-3875215507bmr2909874eec.12.1796417520791; Fri, 04
 Dec 2026 12:52:00 -0800 (PST)
Date: Fri,  4 Dec 2026 20:51:38 +0000
In-Reply-To: <20261204205138.874599-1-elkin@google.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204205138.874599-1-elkin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261204205138.874599-3-elkin@google.com>
Subject: [PATCH v2 2/2] usb: misc: usbio: validate endpoint maxpacket sizes in usbio_probe()
From: Elkin Cruz <elkin@google.com>
To: Hans de Goede <hansg@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Antti Laakso <antti.laakso@linux.intel.com>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

usbio_probe() allocates ctrlbuf, txbuf, and rxbuf directly from the
USB descriptor maxpacket sizes without verifying that each buffer can
hold its packet header. A malformed USB descriptor with a smaller
maxpacket size causes unsigned underflow in length checks and buffer
overflows in usbio_ctrl_msg() and usbio_bulk_msg().

Reject devices with -EIO when control or bulk endpoint maxpacket sizes
are smaller than sizeof(struct usbio_ctrl_packet) or
sizeof(struct usbio_bulk_packet), respectively.

Fixes: 121a0f839dbb ("usb: misc: Add Intel USBIO bridge driver")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---
 drivers/usb/misc/usbio.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/usb/misc/usbio.c b/drivers/usb/misc/usbio.c
index 6142a32c18a9..0d08d75139de 100644
--- a/drivers/usb/misc/usbio.c
+++ b/drivers/usb/misc/usbio.c
@@ -591,6 +591,8 @@ static int usbio_probe(struct usb_interface *intf, const struct usb_device_id *i
 
 	usbio->ctrl_pipe = usb_endpoint_num(&udev->ep0.desc);
 	usbio->ctrlbuf_len = usb_maxpacket(udev, usbio->ctrl_pipe);
+	if (usbio->ctrlbuf_len < sizeof(struct usbio_ctrl_packet))
+		return -EIO;
 	usbio->ctrlbuf = devm_kzalloc(dev, usbio->ctrlbuf_len, GFP_KERNEL);
 	if (!usbio->ctrlbuf)
 		return -ENOMEM;
@@ -609,6 +611,8 @@ static int usbio_probe(struct usb_interface *intf, const struct usb_device_id *i
 		usbio->txbuf_len = 63;
 	else
 		usbio->txbuf_len = usb_endpoint_maxp(ep_out);
+	if (usbio->txbuf_len < sizeof(struct usbio_bulk_packet))
+		return -EIO;
 
 	usbio->txbuf = devm_kzalloc(dev, usbio->txbuf_len, GFP_KERNEL);
 	if (!usbio->txbuf)
@@ -620,6 +624,8 @@ static int usbio_probe(struct usb_interface *intf, const struct usb_device_id *i
 		usbio->rxbuf_len = 63;
 	else
 		usbio->rxbuf_len = usb_endpoint_maxp(ep_in);
+	if (usbio->rxbuf_len < sizeof(struct usbio_bulk_packet))
+		return -EIO;
 
 	usbio->rxbuf = devm_kzalloc(dev, usbio->rxbuf_len, GFP_KERNEL);
 	if (!usbio->rxbuf)
-- 
2.56.1.987.g2ec0ab4260-goog

