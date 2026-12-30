Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666720;
	b=MPy2tBwVSidDl4x17Qk2YU46RHar2HOqG4OjZneSFeYLdXz38VlwsmgLwfHiypYou80q
	 gaPTNGJQiNdiOG6WNerzMyoA3juCI9BcqmE0xcUY9688cLvIpzmeP1+V4IiEtGhH4NsDw
	 135dmuAN2/bJP94PDP6/7GXy5iqRdApEme58AOnrUv+RzRwxN2xZKQZOghZimQVBj0VW3
	 Ov2RuwunRlN4rGEbe1zQYM0PcKRN/LeobGeohC5jjparht6beKg9+aAciL2o79jNiUTnK
	 Am+NpG5BhCoOwnZxTWZGYhzdch3/eT44HPvdIlwL/KxVZLDNFSK+c+ii/rk1F+PSYwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=bzn/EMRos8ZPq6iV3PmeelsdA2vmGOqwGakmJdSkcns=;
	b=jTlZkhgk4Kiy9zdhqSlIky4rhOwnV5QvbQ4n4QH0OnmvxqD8M342qvbLTRDsAl+wC9WW
	 x1g40+nJov6+vx7dtI6imdaQP9G3woH/JwpcPRG/KMc7p2ivN6B3CLUTNsYOYUqJh7NOk
	 ASMlhLxfQXTI4832whOk+6NYL8/P/5RWV0fA4V2WkOhWRSD6cbKCnlDZkGLa6voWZJigY
	 yrjY7PxtcDtAFPvnTp8vHJfdyIa/qszKOaAXon6Acrghgpm7dMhPbx692lKxDL2Gdj8gT
	 singROV5uU8vjmmognLmtODy6rsG7iNQX0cJy/H0Z+NHNWBE0UFHMpznL21Avl3ssXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZxiLUzov;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14828606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 21:38:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14828606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZxiLUzov
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-953d77ea9dcso863134285a.1
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 13:38:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798666719; x=1799271519; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bzn/EMRos8ZPq6iV3PmeelsdA2vmGOqwGakmJdSkcns=;
        b=ZxiLUzovcnEHDW7CpyJKthgKkVWTZQ10jaTBEgFR6DpKzjWuKx4gHdMInXx8xPc1o7
         xFnTn2faJp9eIUkI17c2S12Xv5ITve8O9JSKx7PmR6JZnrk/7Po2HDsYKqJWch+u/il4
         bPeK7GWvEBWDJV3KxGAAIwegAfrk6YfWPoa6heA+3U19iMq2BGAvUzJfRiT2FpXl2q3y
         g3xcX3LeV6QVK+yG7qwOUwBSBxGfomssMEgNCLCEpbvJyMpdmL/5UVDiK2pCpy2YnTCN
         gWNSnX+nblQIMoymSJ3CDizEO3a9wsIsy0aaVfQMAE1sjaF15xI8iYeKnQCZhtJTlRhG
         +7gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798666719; x=1799271519;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bzn/EMRos8ZPq6iV3PmeelsdA2vmGOqwGakmJdSkcns=;
        b=dHRXf6cxV8lMRwe4HdRTN95SQGZTnzUnHFhfWmi4Of8uG59WT+2weg/QTVxPxEfKQt
         +7WPPbW2mJktWxYBqc7z72nj6irjnZwjA0YbbhX7u8ndb7OeAV4mLtINbiNMxltO4LQR
         HU6fgydMyCuKzxW3Sjn1Yo2cOrqrLb0hoGk48rQv+3ptq796MLmaWQmNu6OXuyzjbdXm
         MB0aI7i9jMbY2d2yPOhUoDZufESNLn9NynXSym/WE0gBY1VuDppAMfDr338gn0JbAa7C
         l8BJkxOUCAdb+VVUG+M4ELlvlb0LMCutudb9Z6q6QulVIXCMe/BxAcGfL+MJtX+KKF26
         yvKQ==
X-Gm-Message-State: AB4q+uFhljr1Vwgk306MVuxxhyO5Bnfg2YLzkAAsJ3jagNgKjnBc6Csw
	dQrgQl4yGR/XFEHHdcyjvbjlv89sibqKZTTo32Dd7hpcGxzGMDUaudTy
X-Gm-Gg: AZFdTZcUaTXhFDq9X28TlwEnEJS0Ad5DIv5hTA1iZmQqJirlv8AGcTa+zg0TsEK//tl
	rkEHNZk71GqM/a6ulejRKSPxBtm2tPlWFI2Ze5xkKpwdq5FaELhzpgbZV9WDGVUmf8ibcN9eoUd
	dEPcWPgiv1ry4wCF/yuS70fzQhogQJyj3ZMIGfsYa+YPVTtRANQqg7Rd9kFxvr7bOkSPI/O8WVt
	f+oOnP5wAujX/Ywgh+nLA3vyXHkaDAaohied+nEB7yQP2bWqhE20xsgghgOSPZlSAFHvnpIzvRv
	lwrWv4MeyfPAvANRI8yv0YcC6L6Gvs6VjM7BFbdYwPBvCKkehylkpAFcDTbRUHY4PGrDaWKLiRl
	gOBT57pAIPMQJYmXdz4K0iRE5pQVY7ZUy775yIBt93TD4Uucw7IwZ2xMlOK60xgahG8VUu5tHql
	q4pSyDHn13wz9jRie7Pti9N4eCp1v2yrdbKFWSxkkJkgWbwQ3o9GA3QN+NdSDRWi8Sdk3foAj7U
	KApB1fU/CxwUwpiSQzHOHbezI+vKs4NDhijDsLLaNtebLypUXu2hgd+KBU4WL9ZsZwlhVoPkYvC
	bdz/b4TfZ0Ite/PtoZuje2MLDdD/dVEoBEawl2S/b0qtE6JgYjBd09Yl3aJnx5rDG96iat07Idz
	OuKc=
X-Received: by 2002:a05:620a:c52:b0:957:74ac:2b34 with SMTP id af79cd13be357-95774ac5dcamr4062440785a.12.1798666719046;
        Wed, 30 Dec 2026 13:38:39 -0800 (PST)
Received: from localhost ([72.53.202.194])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9249900e86esm249997386d6.12.2026.12.30.13.38.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 13:38:38 -0800 (PST)
From: Felix Huang <akafelixab@gmail.com>
Date: Wed, 30 Dec 2026 16:38:44 -0500
Subject: [PATCH v2] usb: gadget: uvc: validate dwFrameInterval count
 against bLength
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
Message-Id: <20261230-uvc-dwframeinterval-count-check-v2-1-7cd40ab303fd@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OSw6CMBRFt0I6tqYtyseR+zAMyuMBT6E1bakaw
 t4F3IDDk5zcc2fm0RF6dklm5jCSJ2tWUIeEQa9Nh5yalZkSKpMqFXyKwJtX6/SIZAK6qAcOdjK
 BQ4/w4FDn5zrTaZmKE1tXng5beu+FW/VjP9V3hLDNbkZPPlj32S9EuXn/16LkkucqF0VRKlUXc
 O1GTcMR7MiqZVm+D8lms+AAAAA=
X-Change-ID: 20261230-uvc-dwframeinterval-count-check-cb75b6a39304
To: Neill Kapron <nkapron@google.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Felipe Balbi <balbi@ti.com>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: linux-usb@vger.kernel.org, Felix Huang <akafelixab@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798666728; l=2276;
 i=akafelixab@gmail.com; s=20261128; h=from:subject:message-id;
 bh=8Et07qfzzcIDKUdZ3WZrObjrSOvsQ2pUQd720sk1Cf8=;
 b=1HaFapHkL9/U/dKEjOTrjHjaDwr8+RqdNn8ZIiibLeEwP14xvPyRWDVAPNVHQuuwpOUVvQH+O
 mso38Ji2AVdA8XgPWcw7P1Me5mihEZYwso7TobU+D1wZGzFRO8Ti+x0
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
Changes in v2:
- Use pr_warn_ratelimited() for the over-limit warning: dwFrameInterval
  is world-writable, so repeated writes could flood the kernel log.
- Link to v1: https://patch.msgid.link/20261230-uvc-dwframeinterval-count-check-v1-1-727088922b8c@gmail.com
---
 drivers/usb/gadget/function/uvc_configfs.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/usb/gadget/function/uvc_configfs.c b/drivers/usb/gadget/function/uvc_configfs.c
index 8a54a227a770..31cf2e45d248 100644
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
+		pr_warn_ratelimited("uvc: %d frame intervals do not fit into bLength\n", n);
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

