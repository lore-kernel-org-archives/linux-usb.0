Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870947;
	b=347GKVvyG8zHNs0ddGWYuak+UDvQaCpfU9izB8aGPu1o9cSDlYhQRWPDdRGAifdHzohP
	 8vY+P9tUWjv6sz2otY3vVTiq3LZn0xrrMWmYP/o3CGCYCDQZ9IU0V8ubni+ckhwuxznFC
	 m5ZBKZtA1uyEQNhd2eSGYgobMU2u4hfB2+RWassknQPqGx5l0B8k7q/QXSQpTHUFeaStz
	 KQau9j/OECL//hbd8bpzIXYJiHTSRMlbdNu2O6U/eopuz2PTr3Os3kj7xR0j1NrAy9RAD
	 qtfYNh3GfLedZF8RajZODH+rMNsz20Tbod8DU+EIIh/PALTS106Rdgm6yDYvrkxwL9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8w47RptYb8e9KAtDlsHw9TLxZNh117X+FifR3jY2BYc=;
	b=UJdtiM+iFL5zfrtSQ/jBU0CPQGuaEaE+ZpD1roA9NZsqsT2Hj/1h6NCzlzegkHBldAvH
	 muNOeiwKKkAy6PXk3Wvk4JSKlQVvY2zTeyo3K+03DRI1cWkmKnqbdQh9zgqVlI+itH4hl
	 K/uD231CFKJixjcFZuKrcXW3aCeEgAP41XIitAs9VCrcYgI0Ijacw0JmIt0PlmtBCCGKQ
	 Myv0hPvDX7IOujjPSbCBqSPp5/+jQfDKn8XacD3JE6stocPyPD42jCxMDOfowi+xl5joz
	 t28oCLzLduh1jXNub5mWhYHoke2Db3yzIYfBQDpWX2ZCjsq36CKGmWDr4HifD4bQ/JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=YxkXEc0j;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 589AA606A31D
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 02:49:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 589AA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=YxkXEc0j
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3866a784546so2397776eec.0
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 18:49:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796870945; x=1797475745; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8w47RptYb8e9KAtDlsHw9TLxZNh117X+FifR3jY2BYc=;
        b=YxkXEc0j0y+sTAy/GEihMPZDajOWHA5SPBzwBHL7+dryoGbc3YUpeOyjsSpZGGN67b
         8RmGYS3uYETnTcWHcnk8YndsRShFApXZ/YMBXpRQjtApalMHqvEJF3BKzng3OkHpWXSv
         c6jBfks5k0ONIWDX6GEk+1Lrk+3HjYBh5tWAQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796870945; x=1797475745;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8w47RptYb8e9KAtDlsHw9TLxZNh117X+FifR3jY2BYc=;
        b=SXkYKQ2hyjJ2dN7MHqjUlbKXQYLfTks2eTZoA5wbO4Idm/J3BMyfBvX4lgPKKdfIZ8
         61nju/TfQETvkutgDWOdL6kJzjKbGos3omvUjAGBFCJGeehwQHxPJIo/Y0IpeVYiGazN
         f8kMKthZlOvDi7duL9TqvdDae8ni8PY6nv8GkeUzry+Kxh0ZH3MreM4ovMkUF0Dd2+Nk
         /HPTvwolfD3pzD7PCvgTmVnHpGgx7r2BFJ52+IJHvrDfP40W/f1baRT3PJSjCy5PlYEW
         fMlSNHfUz1meFrOR/Hv1Ih3kDiMfuiEgDDN45G6fHUMD6deaPFv/OAI4qFEAgLght6CX
         xEGA==
X-Forwarded-Encrypted: i=1; AL+hErErHpMFy1a0xgA+bch6Xm+BHW76QKQ/N01L0IbcoFaO2Lsyzvvtk8dds9kZqlftDibS3blb6uVqQ9E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBhyO6DTZeinTlHz39UOKZGCWMHY35G0gDq/zfyoLJFsKg24Ks
	fg7gKqq0Vui67lI8kJQCVRVSePazJ8bQcpl6cWuktOUcoiSSLEr8Tg03Uq+Ichqwyt8=
X-Gm-Gg: AZFdTZdnAQKiyj3ge462nS0YcKbcqXBc+sqG+c9OmufSvDbkah8SEt7pT3EIjSEz8Fq
	9wzmtnWr+MGZhTZh90b2dCqMYhqp71g2wbPcGy1EvfZ6aY+1HPlkZL+u2C0wn2Ku/XuN4BQ9TBK
	2z3VsekPy2ot4Rb0G7vyNhvKT9n829aiJP0j32wI31Pzl2WchZCNd0/kS/5Wc8lu6MA3GcPgTVP
	wYtDzLLwdgmgV8i82uYWWFGM0U92DsF5JsLSGdDQOOMzck8MmZapBnXFpWsD4CmqkQtuvkRZNvi
	zvy9Z6pPZ7GHH81omfiLxMIxhetZDqFNJIZ4PhQ/Vb09s0ikuq601i7QDJuWZFE4WXex+AYwFjX
	mDRnIw2MWUVx4iKr3Rp42T/5aT6Po/VautXraltt5DMzPP1EIKmsjfIYVitLHO+XyuDutPZmSlr
	strwt6FHVTXbyqsV8s6iDEz47xnn0vlvChDRndQf3HCeWeGET5wB/pQTKoOx9zTgAPtFQAGHszS
	Lq4NsmdSFen/meEIjDWT8u17rkeamuRQXOs14DlnCK3BnYl+FUMpBsiCJDgX+TMWlUxS+V5PFti
	C8OGYd/Ok5Y4dZM1BAZloBMa4hF1isU+dkkGOGI821SS+G7FVObIBgcc6hhRtgi1v6tahlqCKd8
	6MQYOIxF/w6+cv+kdRwuOXQ1pdbH1DZaI9ebMS7f+i+RQI8t4EhxqZ0dnNWop/QZe
X-Received: by 2002:a05:7300:e58b:b0:387:43ad:1d4c with SMTP id 5a478bee46e88-389bc32fbaamr6792157eec.7.1796870945173;
        Wed, 09 Dec 2026 18:49:05 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef24cbcsm14590632eec.5.2026.12.09.18.49.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:49:04 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>
Subject: [PATCH] usb: gadget: u_os_desc: fix heap overflow in usb_ext_prop_put_name()
Date: Thu, 10 Dec 2026 08:19:00 +0530
Message-Id: <20261210024900.1945799-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

When the USB host asks a gadget for the MS OS extended properties of an
interface, fill_ext_prop() writes them into a 4096-byte buffer.  For
each property it calls usb_ext_prop_put_name().  That function converts
the name to UTF-16 into a slot of pnl bytes, NUL included.

The conversion is not limited to the slot.  utf8s_to_utf16s() gets
strlen(name) as the input length and pnl - 2 as the output limit.  That
limit counts 16-bit characters, not bytes, so it allows about twice the
slot.  Names made in configfs end in a NUL and always fit.  FunctionFS
copies the names from its descriptors back to back and does not require
a NUL, so strlen() can run on into the following names.  fill_ext_prop()
only checks the declared sizes.  With long names, the last property
then writes its name past the end of the buffer:

  BUG: KASAN: slab-out-of-bounds in utf8s_to_utf16s+0xd0/0x350
  Write of size 2 at addr ffff88804a7c7000 by task swapper/1/0
   put_utf16 (fs/nls/nls_base.c:124)
   utf8s_to_utf16s (fs/nls/nls_base.c:168)
   usb_ext_prop_put_name (drivers/usb/gadget/u_os_desc.h:86)
   fill_ext_prop (drivers/usb/gadget/composite.c:1714)
   composite_setup (drivers/usb/gadget/composite.c:2134)

The names come from whoever writes the FunctionFS descriptors: root, or
a user that root mounted the instance for with uid= and gid=.  By the
code, each time the host asks for the properties, the kernel then writes
up to 473 bytes past the buffer, with contents taken from those names.

Limit the input to pnl / 2 bytes and the output to pnl / 2 - 1
characters, so the name and its NUL stay in the slot.  configfs names
come out as before.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: f0175ab51993 ("usb: gadget: f_fs: OS descriptors support")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on d70570cf8003 with KASAN and dummy_hcd.  The test gives a
FunctionFS gadget ten properties with 241-byte names and no NUL, then
reads them through usbfs.  KASAN reported in 3 of 3 boots before the
fix and in none of 3 after; the request returns 255 bytes both times.
The same with uid 65534 writing the descriptors on an instance mounted
for it: a report before, none after.  For configfs properties and short
FunctionFS names, with and without a NUL, the host reads the same bytes
before and after.  Reproducer available on request.

 drivers/usb/gadget/u_os_desc.h | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/gadget/u_os_desc.h b/drivers/usb/gadget/u_os_desc.h
index f8b9f0faa9b1..b3d2aee9ea01 100644
--- a/drivers/usb/gadget/u_os_desc.h
+++ b/drivers/usb/gadget/u_os_desc.h
@@ -83,8 +83,11 @@ static inline int usb_ext_prop_put_name(u8 *buf, const char *name, int pnl)
 	int result;
 
 	put_unaligned_le16(pnl, usb_ext_prop_name_len_ptr(buf));
-	result = utf8s_to_utf16s(name, strlen(name), UTF16_LITTLE_ENDIAN,
-		(wchar_t *) usb_ext_prop_name_ptr(buf), pnl - 2);
+	/* pnl is the size of the UTF-16 name in bytes, NUL included */
+	result = utf8s_to_utf16s(name, strnlen(name, pnl / 2),
+				 UTF16_LITTLE_ENDIAN,
+				 (wchar_t *)usb_ext_prop_name_ptr(buf),
+				 pnl / 2 - 1);
 	if (result < 0)
 		return result;
 
-- 
2.34.1

