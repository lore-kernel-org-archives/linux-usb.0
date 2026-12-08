Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714639;
	b=rSmR5pwITCv9SrzNYOfBkB5bPSiRZf+uIWtdL6+dsKAd6L/9zTJN6xezmnpK+lVuK6q/
	 eeuc6xwvUdpQujDSuDD7hvZjsF7/EhlWOYEg+tfx1Udwg5TY9nUWFA+vamwGV++dvz8T3
	 pZ0Fp1Sogb0JzjrcLcj+n9M8P7RmOgHs0vY1+p0OUgABec+1xhbsMT9LCGcori0jk32KV
	 iBOU43KI6Ovb/hP8/ASXw4hOGXxvlz7zLIHQ/nyXNAGaBzjRpNkki1AHiaT0AxraP2+Oq
	 N348/GnvfnhJn/Lt8jHhrgosMn7c7enu/MFT7RGou2CNm6wLBfrJlD0Xzg0yF8MJk5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mLzWwjDjkyvG02dvnirndU/26h8bH2ySoF5FlYwvUrU=;
	b=Js+iEUFRwPzbgHhsTBYTqPobzT+WzF63wGIwWJ3gqXn5say7badxteMd7Tz3xTunCzVI
	 XFRMZuGCVqQuYjQOBPbqBaE1P100dhz/W4YgQHhM6H8+wmEfNvvGlR2mdjzZYJnk0JI/s
	 gfD/BiC0cMKIWzAN2LT58Jx7IyaYe+1IbGZgXztmnANvTaWOPtNEKUiHD/plPR5u6yTPN
	 2x4bt34sbgrjKhw8K866w1pHMRxA3oDc/dEORYRe6wlsxKIopd9hmZaPZmPPRNmxU/tbF
	 ovwp4S1oQ3V1E0AAvXSh9HtWz7fdty75yIsYb/IdEdxcBlGQuh92kuYiC2lBiG12uOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b="Pos/f9vw";
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B2F5606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 07:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B2F5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=Pos/f9vw
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce16016c6faso637236a12.0
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 23:23:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796714638; x=1797319438; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mLzWwjDjkyvG02dvnirndU/26h8bH2ySoF5FlYwvUrU=;
        b=Pos/f9vwgZdnCpes6T0ITwBnIdoSi4gDayH8VZ4uq1Of8DJSEyUEvko4MX7oGavbL9
         mlDBBqGtNAfBgmCTbbNDOz6ndYfjEIcddmtp2ApK144uBzPOcN4i3oF4p3jwkK8PnTOv
         20VXwkIXl6mKdSU0Hh/sDFPvkB2hFUSwkiggo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796714638; x=1797319438;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mLzWwjDjkyvG02dvnirndU/26h8bH2ySoF5FlYwvUrU=;
        b=PoYzZbRyqxXyNZaRxifZMntRhsJ+hDSigUPXKhUxeLQU36TrDKjM7w9wZIXqsEO3zy
         UdeYDVl/c+Xdy5CEKoFaf/LNPT7HqSp17AxfupGL3RX7a+FnpIyVANMfr7VsFhHnX3Qg
         qrlZBXb3ieB4Kzal4BIg13g8zctBRidjqR338zgfckABB3ANbqyyIhCKG9dbRElt211T
         G+cWyA0s40tx1otdAmZbLcZLeSPPIY4zj0kBwkCCNKMVIcyg8T3EnnFRhwIKNtNZGl7K
         mI2CxfpeDtTgJxDImjLZEN8yG8ZvTjJGM8CER0IuCdTqRzjXCkIRGwKEy7zYgqfrTQf2
         SJKg==
X-Forwarded-Encrypted: i=1; AL+hErFRS+n5tCdTgWBr/FqEwkXSn2kF26zIU9xzvzOb0rSNa3HnmWmIODBRWix6E0eNqRHL6vLzL4YKG8I=@vger.kernel.org
X-Gm-Message-State: APuU4Z9gkLqEx17Y3C7bNop1F4K4Pg5AO0ATULCmech5PKNh/nFfoSz3
	OLMCeoWETjV9JHAgSH+I3VM5h+Uk84XvhNk5tnal9/oTHA1WgsoRmcjAHn6uFMRKqOs=
X-Gm-Gg: AZFdTZex/sEVgeQoKh2nJW/6os6/H7ebyJ0IYGSfk3jSmmdQbYn0AP65Bp31nNKX3vZ
	kqDFLMkoBpA3VqfuGwEHYvKKy25u29dqPiNLhacg9ztkpbd7s63t/YVmCzg21ofhU/zCyyLnY/T
	UhI/6TsNFIEKL6kJsp5D85wil9BBpC4ElORo6bEml271BZmOuA2YnQwUKqMXBqhiRPjvWJqdekT
	+DWLLKa+WtQWYuTV5Q7ObXOKlzDMIGt1xFgCdTsHhGIiNW2UPDnRZ7dlOI+7mf773fzj5shuYLh
	pmCaSchYrtKwmXz6RnfZt9Ete7v9hAC1moNvsI+DgXWNaENoea7U/IQ4ZEw3MZkNuSRqWBR9ll9
	zDaRftxpoqVsrGJGRH0njuRJv3u7qnqUpxF8Ybxh5Ifqu9WLfebl4VjiJO9n3cCUBsM56n/eMAj
	kfe7YtA6X0ivE1ZcilOQQu0RSniDh02trL3iDMD4sQ8ckt5tmt02gzc/pSHfvYNglF8Tie2r0RY
	Qlv2iTqV+F3yew7WwkwB1lzT2sJSg6qpvLjtJfXOrF34alndIvN5HbLGcF20ILWlmmNmU5OVhg3
	FBED8RSYILd5pbQ9y5S54m+txUobEmdeoy+1tP6HQPBhqodgyYnY2yuUJvQpBbDxZZUxxVVYZDR
	poBsGNeuUp25k7fAOGsC1Yvgo8XeJ1BupSdzI/MtQ2woCa7ypJPkmFLG7qmyZEk1tuIneLu5KDg
	Z8kXkSofPaIw==
X-Received: by 2002:a05:6a21:2212:b0:414:254c:866a with SMTP id adf61e73a8af0-41563014d6emr13346682637.73.1796714637636;
        Mon, 07 Dec 2026 23:23:57 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce12355c744sm6506198a12.8.2026.12.07.23.23.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 23:23:57 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>
Subject: [PATCH] usb: gadget: configfs: treat UNICODE_MULTI properties as Unicode
Date: Tue,  8 Dec 2026 12:53:52 +0530
Message-Id: <20261208072352.3800545-1-piyus@iiitd.ac.in>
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

ext_prop_data_store() keeps the data_len of a Unicode extended property
(types 1, 2 and 6) in UTF-16 bytes, twice the stored string plus a NUL,
and ext_prop_type_store() doubles or halves data_len when the type
changes between those and the binary types 3, 4 and 5.  Type 7,
USB_EXT_PROP_UNICODE_MULTI, is accepted but is in neither group: after
type 1 -> 7 the doubled length stays, and ext_prop_data_show() copies
that many bytes from a buffer about half that size.  Writing type 3,
64 bytes of data, type 1 and type 7, then reading data:

  BUG: KASAN: slab-out-of-bounds in ext_prop_data_show+0x81/0xa0
  Read of size 128 at addr ffff888045abfa00 by task x/9429
   ext_prop_data_show (drivers/usb/gadget/configfs.c:1339)
   fill_read_buffer (fs/configfs/file.c:68)
   configfs_read_iter (fs/configfs/file.c:88)
   vfs_read (fs/read_write.c:554)

Type 7 -> 3 keeps it too, so each 3 -> 1 -> 7 -> 3 cycle doubles
data_len again: seven cycles on 64 bytes make show() copy 8192 bytes,
more than the PAGE_SIZE buffer configfs passes to it.  For such a
binary property fill_ext_prop() copies data_len bytes into the extended
properties descriptor when the host asks for it (KASAN: read of size
130 from the 65-byte buffer, in composite_setup()).  Only root can
write these attributes; any user can read data.

Treat USB_EXT_PROP_UNICODE_MULTI as Unicode in all three functions, as
FunctionFS already does for its OS descriptors.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: 7419485f197c ("usb: gadget: configfs: OS Extended Properties descriptors support")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested with KASAN on d70570cf8003 (the ext_prop code is the same in
origin/master and next-20261204): before, 13 of 13 over-long copies
(1 -> 7, 3 -> 1 -> 7, seven cycles, a 4095-byte value, the descriptor
via dummy_hcd); after, none of 19: show() returns 64 or 65 bytes and the
host gets 65.  Unchanged here: a type change still leaves the dwLength
total (desc->ext_prop_len) as it was.  Reproducer available on request.

 drivers/usb/gadget/configfs.c | 31 ++++++++++++++++---------------
 1 file changed, 16 insertions(+), 15 deletions(-)

diff --git a/drivers/usb/gadget/configfs.c b/drivers/usb/gadget/configfs.c
index 568b2a0a6df8..7acadd9c2b8c 100644
--- a/drivers/usb/gadget/configfs.c
+++ b/drivers/usb/gadget/configfs.c
@@ -1283,6 +1283,15 @@ static inline struct usb_os_desc_ext_prop
 	return container_of(item, struct usb_os_desc_ext_prop, item);
 }
 
+/* For these types data_len is the UTF-16 length of data, in bytes */
+static bool ext_prop_type_is_unicode(u8 type)
+{
+	return type == USB_EXT_PROP_UNICODE ||
+	       type == USB_EXT_PROP_UNICODE_ENV ||
+	       type == USB_EXT_PROP_UNICODE_LINK ||
+	       type == USB_EXT_PROP_UNICODE_MULTI;
+}
+
 static ssize_t ext_prop_type_show(struct config_item *item, char *page)
 {
 	return sprintf(page, "%d\n", to_usb_os_desc_ext_prop(item)->type);
@@ -1309,16 +1318,12 @@ static ssize_t ext_prop_type_store(struct config_item *item,
 	if ((ext_prop->type == USB_EXT_PROP_BINARY ||
 	    ext_prop->type == USB_EXT_PROP_LE32 ||
 	    ext_prop->type == USB_EXT_PROP_BE32) &&
-	    (type == USB_EXT_PROP_UNICODE ||
-	    type == USB_EXT_PROP_UNICODE_ENV ||
-	    type == USB_EXT_PROP_UNICODE_LINK))
+	    ext_prop_type_is_unicode(type))
 		ext_prop->data_len <<= 1;
-	else if ((ext_prop->type == USB_EXT_PROP_UNICODE ||
-		   ext_prop->type == USB_EXT_PROP_UNICODE_ENV ||
-		   ext_prop->type == USB_EXT_PROP_UNICODE_LINK) &&
-		   (type == USB_EXT_PROP_BINARY ||
-		   type == USB_EXT_PROP_LE32 ||
-		   type == USB_EXT_PROP_BE32))
+	else if (ext_prop_type_is_unicode(ext_prop->type) &&
+		 (type == USB_EXT_PROP_BINARY ||
+		  type == USB_EXT_PROP_LE32 ||
+		  type == USB_EXT_PROP_BE32))
 		ext_prop->data_len >>= 1;
 	ext_prop->type = type;
 
@@ -1332,9 +1337,7 @@ static ssize_t ext_prop_data_show(struct config_item *item, char *page)
 	struct usb_os_desc_ext_prop *ext_prop = to_usb_os_desc_ext_prop(item);
 	int len = ext_prop->data_len;
 
-	if (ext_prop->type == USB_EXT_PROP_UNICODE ||
-	    ext_prop->type == USB_EXT_PROP_UNICODE_ENV ||
-	    ext_prop->type == USB_EXT_PROP_UNICODE_LINK)
+	if (ext_prop_type_is_unicode(ext_prop->type))
 		len >>= 1;
 	memcpy(page, ext_prop->data, len);
 
@@ -1363,9 +1366,7 @@ static ssize_t ext_prop_data_store(struct config_item *item,
 	desc->ext_prop_len -= ext_prop->data_len;
 	ext_prop->data_len = len;
 	desc->ext_prop_len += ext_prop->data_len;
-	if (ext_prop->type == USB_EXT_PROP_UNICODE ||
-	    ext_prop->type == USB_EXT_PROP_UNICODE_ENV ||
-	    ext_prop->type == USB_EXT_PROP_UNICODE_LINK) {
+	if (ext_prop_type_is_unicode(ext_prop->type)) {
 		desc->ext_prop_len -= ext_prop->data_len;
 		ext_prop->data_len <<= 1;
 		ext_prop->data_len += 2;
-- 
2.34.1

