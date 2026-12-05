Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796468947;
	b=G9GWsYi/owOwf8PH60NZe3pBeziaSxklNz4xqF0Q9nfJVWZG+ckzi0bpf15DlVeD9xm/
	 5XiL3EAOZXri3H/BSbRrJUvTUvzbUFIl+VIAhH9mFW84u/YePlxmzaMplKc7uy/24JQi7
	 XpeZfhOFxoNT8lphR9K5DEdPVL8luN9pb/DmUYjm1/pYEnR/eKyjQXGJzr2hmi+d815Vq
	 5rfF+aXlo4zTqDj54//a8f1pvO7c6T9989Fm3/TU8qM/557vwSmLMbHqJixPo8isPDCmn
	 xI7zfpEi3j7c90Jp3+3yGuD7HYRGVElHt98Zv1b7weUE9YiJic0Epj+uSIyaRFQqLpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8oAdMivOnW0C2wGlbMj+WH4PzJuwZNEpxOILAYKvoqc=;
	b=TSjIpUh27DZCmmTjrA6l+3TzprdmX5lpafTIzuybeJbtd452565YY+Af82NAJdRiTWAo
	 IrGGc1gWAdPcf88I19s7HRe981RbRkerhjS8ISZyhTCCAptsXOgoJTnpdO1tgat903y/9
	 8vrX/gZClexWeRZC3rd6bEH01dbVVVcr1Xr0LoC7y3+hhmUcaz8SURMNw06HayBuZTCYl
	 FVO5qQU81+taiXS4bRZomKWEvOe0OcWWEWAQd+/pDWlP/WxXo2FB330fGHeX5W8srvl/j
	 E/ReH9qPK37pdwZI88rvoaQsw1kwozjZaBPnYSBP1U/L42dqfMEAL9tlo+zoU2dfL6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jNK778jB;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC889606A332
	for <linux-usb@vger.kernel.org>; Sat,  5 Dec 2026 11:09:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC889606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jNK778jB
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3282db206d3so332969eec.0
        for <linux-usb@vger.kernel.org>; Sat, 05 Dec 2026 03:09:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796468946; x=1797073746; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8oAdMivOnW0C2wGlbMj+WH4PzJuwZNEpxOILAYKvoqc=;
        b=jNK778jBppmtsKPkqV7n7jqFVWIMBSFDVUzTy5VqBtQ8jlT1PINY33bL0peHolkdJM
         kw2P39IJtjJeYx7r9TdLX9GwByiVeJfuWl1LGxS42Wb2SLv/NiOGOvG/QbpmidU8BhJS
         eHbQE9PR9Wh/jbZdp2qbJQxm/XS8MXZELeT3CkorBp1yKUtrme/vA2Uc/9NNbbgXjzxT
         OdUtxMuzfQxEWR08tk9saXmyj2KSF+RnmsIUBdPg5p029NSOGLobNWZso9beknNnbeP5
         RfsfwlWxPhgRZOe7VXlZt2YMIK2PH7M8YKoHJaFgluVamlJd8p4E/jmBRlKAQaqfN1H6
         W1MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796468946; x=1797073746;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8oAdMivOnW0C2wGlbMj+WH4PzJuwZNEpxOILAYKvoqc=;
        b=gAa1YjbJyWEpy2zbK2wTpUOziKJdIfL0tAU1YExjKaZVRFosilK4LHRdeVmGyS+r6D
         TEeAeUb3zHSJyh2i3TpC+7vD2VQ2dDRFBoc8FmF4Z8DvlEYTXH4pGsuKwP3FV5cUByB4
         ga0ltO0HNjEKjjKlPgIKu1bZyNcemjk9SRZsXT4IX+7pEpYgaX1rJPutuLpd8H75shCz
         hXAY+aUYDjbFSkoI1iOgIM/nq69qtOyXXyWiipQhMvj4jWluFtx6HMPKA5Ubj+AYw3ws
         0GUUTf5miUppf+cK1faBWVEnCZhr3bDoFbHRmpgV88tPmk+td0k326WUj3KYkZ+P9fDO
         eRgQ==
X-Forwarded-Encrypted: i=1; AL+hErEcLdNn0vloZtKQWU3SXMwF3EKq8Rh1diZT/cf+QuCUrCG63yxEN5zo3ldWHvz0MDT8ar0zZTDW7pY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYcZPk8FwRCJ77IoitgOb82Tx8v+fKyC/y2qLoxWu0RPVUZ7mH
	LkXRi2XE64vxdb6XCG45i5f7qtrgRAKGidvPath2M/eBFFFButyCV6kw
X-Gm-Gg: AZFdTZeYqctXDCdhgFKtc/y4jFviJlOxBndE2WgerNRCGNAoJZDAA7LIfSIS2GhjE6e
	E9s2pBWthhzqOlOzT+vOmO5MFuDMUZAekZgQQsBNMPi3Aw/gpyjimHdafW9exedhjXcoUBNLX9Z
	8hoMHl1ZZEypNJulHZ3WUlRIh7kzn9QRRlUAR33QccoUnBDU8esslB6cY4LA/p3VWYxH60UEZhR
	PKTyqpBSX/IhhOuGqPi0GQb98hXzLl8W0Z5Gx/NXLlERaxrC9MlfTRgq+cZa1PF57A8IeH6JK/F
	qVcHE02MQ3X051NHldKig6x5TbuZ3LKsbV2SESXx7ysszWhZUhTcAddNhcyXxNh/q2vh4/j/PoI
	HS1NCOXJpf9vBWMs+EAy7NwBUqh2eI7yAyC5/Lxko8LYH3Z2juCxbomr9HE4btA/OiVQfDTW9mv
	5WQ+cwrUO6F+qb03RlR04jS0X+nykVBROjbz199dUAMSA2X5p5i186PjZ2mJAmAnwd0XkHNYlt6
	aGSu8pOHTV5JNqgNnCFmDRYUUtBY+n1ToP/arBcOhfbqDx3qsHLPUlSThksTm/NWgoMSmDMr9DT
	Ih/ncKHVJtq+50nIupxyaotjGohSYqlRAviuKVSzXJ8=
X-Received: by 2002:a05:693c:894d:20b0:387:6059:8c31 with SMTP id 5a478bee46e88-3876059b51fmr2530084eec.21.1796468945881;
        Sat, 05 Dec 2026 03:09:05 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875226fa94sm16929678eec.29.2026.12.05.03.09.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 03:09:05 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Ruslan Bilovol <ruslan.bilovol@gmail.com>,
	Pavel Hofman <pavel.hofman@ivitera.com>,
	linux-usb@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/6] usb: gadget: f_uac2: use per-instance feature unit IDs in control requests
Date: Sat,  5 Dec 2026 11:08:26 +0000
Message-ID: <20261205110831.204588-2-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205110831.204588-1-vineet789thakran@gmail.com>
References: <20261205110831.204588-1-vineet789thakran@gmail.com>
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

The class-specific control request handlers look up the feature unit
IDs through the file-scope in_feature_unit_desc/out_feature_unit_desc
pointers. These pointers are shared by every f_uac2 instance, but each
instance allocates its own descriptors in afunc_bind() and
afunc_unbind() frees them and sets the pointers to NULL.

So once one instance unbinds, every other instance that is still bound
dereferences a NULL pointer on the next feature unit control request
from the host. With two gadgets, each with a uac2 function on its own
UDC, unbinding the first gadget and connecting the second to a host
gives:

  Unable to handle kernel NULL pointer dereference
  pc : afunc_setup+0x2f8/0x568

afunc_bind() already stores each unit ID in agdev->params.p_fu.id and
agdev->params.c_fu.id, which live as long as the instance. Make the
USB_IN_FU_ID()/USB_OUT_FU_ID() macros read those per-instance values
instead, and fill them directly from the descriptors in afunc_bind().

This also means nothing uses the feature unit descriptors after bind,
which a later patch in this series relies on.

Fixes: eaf6cbe09920 ("usb: gadget: f_uac2: add volume and mute support")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 drivers/usb/gadget/function/f_uac2.c | 30 ++++++++++++++--------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/drivers/usb/gadget/function/f_uac2.c b/drivers/usb/gadget/function/f_uac2.c
index a5f3d4d6c34b..dca8c6d7640c 100644
--- a/drivers/usb/gadget/function/f_uac2.c
+++ b/drivers/usb/gadget/function/f_uac2.c
@@ -31,8 +31,8 @@
  */
 #define USB_OUT_CLK_ID	(out_clk_src_desc.bClockID)
 #define USB_IN_CLK_ID	(in_clk_src_desc.bClockID)
-#define USB_OUT_FU_ID	(out_feature_unit_desc->bUnitID)
-#define USB_IN_FU_ID	(in_feature_unit_desc->bUnitID)
+#define USB_OUT_FU_ID(_agdev)	((_agdev)->params.c_fu.id)
+#define USB_IN_FU_ID(_agdev)	((_agdev)->params.p_fu.id)
 
 #define CONTROL_ABSENT	0
 #define CONTROL_RDONLY	1
@@ -1340,7 +1340,7 @@ afunc_bind(struct usb_configuration *cfg, struct usb_function *fn)
 			sizeof(agdev->params.p_srates));
 	agdev->params.p_ssize = uac2_opts->p_ssize;
 	if (FUIN_EN(uac2_opts)) {
-		agdev->params.p_fu.id = USB_IN_FU_ID;
+		agdev->params.p_fu.id = in_feature_unit_desc->bUnitID;
 		agdev->params.p_fu.mute_present = uac2_opts->p_mute_present;
 		agdev->params.p_fu.volume_present = uac2_opts->p_volume_present;
 		agdev->params.p_fu.volume_min = uac2_opts->p_volume_min;
@@ -1352,7 +1352,7 @@ afunc_bind(struct usb_configuration *cfg, struct usb_function *fn)
 			sizeof(agdev->params.c_srates));
 	agdev->params.c_ssize = uac2_opts->c_ssize;
 	if (FUOUT_EN(uac2_opts)) {
-		agdev->params.c_fu.id = USB_OUT_FU_ID;
+		agdev->params.c_fu.id = out_feature_unit_desc->bUnitID;
 		agdev->params.c_fu.mute_present = uac2_opts->c_mute_present;
 		agdev->params.c_fu.volume_present = uac2_opts->c_volume_present;
 		agdev->params.c_fu.volume_min = uac2_opts->c_volume_min;
@@ -1586,11 +1586,11 @@ in_rq_cur(struct usb_function *fn, const struct usb_ctrlrequest *cr)
 				"%s:%d control_selector=%d TODO!\n",
 				__func__, __LINE__, control_selector);
 		}
-	} else if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID)) ||
-			(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID))) {
+	} else if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID(agdev))) ||
+			(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID(agdev)))) {
 		unsigned int is_playback = 0;
 
-		if (FUIN_EN(opts) && (entity_id == USB_IN_FU_ID))
+		if (FUIN_EN(opts) && (entity_id == USB_IN_FU_ID(agdev)))
 			is_playback = 1;
 
 		if (control_selector == UAC_FU_MUTE) {
@@ -1675,11 +1675,11 @@ in_rq_range(struct usb_function *fn, const struct usb_ctrlrequest *cr)
 				"%s:%d control_selector=%d TODO!\n",
 				__func__, __LINE__, control_selector);
 		}
-	} else if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID)) ||
-			(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID))) {
+	} else if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID(agdev))) ||
+			(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID(agdev)))) {
 		unsigned int is_playback = 0;
 
-		if (FUIN_EN(opts) && (entity_id == USB_IN_FU_ID))
+		if (FUIN_EN(opts) && (entity_id == USB_IN_FU_ID(agdev)))
 			is_playback = 1;
 
 		if (control_selector == UAC_FU_VOLUME) {
@@ -1765,11 +1765,11 @@ out_rq_cur_complete(struct usb_ep *ep, struct usb_request *req)
 		return;
 	}
 
-	if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID)) ||
-		(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID))) {
+	if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID(agdev))) ||
+		(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID(agdev)))) {
 		unsigned int is_playback = 0;
 
-		if (FUIN_EN(opts) && (entity_id == USB_IN_FU_ID))
+		if (FUIN_EN(opts) && (entity_id == USB_IN_FU_ID(agdev)))
 			is_playback = 1;
 
 		if (control_selector == UAC_FU_MUTE) {
@@ -1819,8 +1819,8 @@ out_rq_cur(struct usb_function *fn, const struct usb_ctrlrequest *cr)
 			req->complete = uac2_cs_control_sam_freq;
 			return w_length;
 		}
-	} else if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID)) ||
-			(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID))) {
+	} else if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID(agdev))) ||
+			(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID(agdev)))) {
 		memcpy(&uac2->setup_cr, cr, sizeof(*cr));
 		req->context = agdev;
 		req->complete = out_rq_cur_complete;
-- 
2.43.0

