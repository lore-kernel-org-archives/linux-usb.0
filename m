Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326801;
	b=tImuoIATP01eXDyP1VSx1c6YW43YoVCkdPPkiH1CZvTNlj8SUIiif5Zb2Ad3CMnF4tRn
	 ZdhosI3XkwjUOnOIg3tRRMO2jyJUjJ3v7xnMKUYPnktApE0UxaV5mYjO2WQ4yKHb9PgVB
	 hNu7V5pSYLlq7lhA372E65vtRydjbWUad9UtpY4c+GCDGFu9qDUL5qFnU3kojZn2QkgwM
	 opT+vWABUFb0wqQ96f93NIVz7Hy5sHYOy/h7gWlDRTXCfqILdOHeDnYDryilbs0SOQHU/
	 nQfd0/N4yxuHmMSIBkO7QMGLEVqOnpxNa/E0T3TFHe56dD0YMk3DIsKcMum6Nz/aa9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=etmkE5SfsjDALVgXRXdsM96NucfUcST0ngJAbHmxqqM=;
	b=dY+Bhf0uejfCt+clI/ykFKPEvfp4OcOa0pWzAO4f6kTgKCMXThf2SYLMpqK9GUHI+0EJ
	 QArVxw1rcNDFWnyoBuhOnktJAXH8fhJKewhf27XGSkwcM28faevzfcMRlUb8loOECdXzC
	 G06tE88rTqkJnExHQvb28spBAUIz19ySQQsiDHzBFMDbq5UdNO2WQiUfSlguyMe2WOIi+
	 WncsLnpyq6X8JlEMWF7YRjti2GwGEsYEVURV0vq+3xFoj7EKbWVGet5+FewKqYYOMwPan
	 tArNaVZsbUjB6f1z9M5Q111+2TnLf551dvL7ORm7kzIqnH/hooPscXCH6/odgetjviQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sLeutBSd;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6700F60A3808
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 19:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6700F60A3808
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sLeutBSd
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-53644ab1f7bso964571cf.3
        for <linux-usb@vger.kernel.org>; Thu, 03 Dec 2026 11:40:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796326800; x=1796931600; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=etmkE5SfsjDALVgXRXdsM96NucfUcST0ngJAbHmxqqM=;
        b=sLeutBSdHKi6JyfF/1CbNLsilBmHeGLSjLWCdbfXyYOFg5lULX1t/fPjmuw8A3ZsDS
         eNZIsic26QmFleH3PfrXqMH2hDXS/8aJ942Mqbo+7NGJLcjOn9N7P/kDqpG7KGorI1tp
         sAul85LIZaULQhSlbCZB6NyDKbQ88OnC7a+Tkc9ZmupyE5EdNRLawKUBHAuEPJqhrhSF
         z2H7hlO6C+pb7/ryqDH2we3QWuWuC6Wo+BKLeDSFiP52eBLN89V7UfEMh7bWe1RKAXxs
         1m5CFs1gYFrFnjSHmBgKluJQ2DbZNBRE6Sco0rUFde96CnIsQRKYKNstVbd11jcDu8r2
         NkoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326800; x=1796931600;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=etmkE5SfsjDALVgXRXdsM96NucfUcST0ngJAbHmxqqM=;
        b=0Gy2kt5UUy9LKIv6eoXjVvnyTLsztZabVbVX0y+bcCsDpNN0M96EAhBjhdTFBsyURF
         +lrVFK8bXE2mSQmH7r4uluYbK2l8ySDUiB6VkA1RlLGHV6+MsjdcE0e9w0zi4wUv4Laz
         hbWaragaPzGkt3ln9irVnKY01i1hDkiK/m3jB7WZWYKLzC0AqFrsVx9Mm0wQP9L4/K0b
         ND6BQp/Fi5adAe1+Ps0yW4D+6PBsvb+svXeWeZ6lf5+wtpYDhubYdqCOpxIxUQuCjRgd
         E1vjlTFCRgNDi71IsfLItkMJSBEfcV5dadF9XHhII4esJ4ypp25BRdEiLB/fye112DBP
         L0EA==
X-Forwarded-Encrypted: i=1; AL+hErEamVRQVCLRdQsT7FA9vkKptfl5C939AkNZQjC/ugfOJBe6HrV/Y7Nx9NhFalKWDov79HHwR/DfSVk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/opsG8XW2UQm2D3HVT9CDr16CP82jvXYL+EeOQPXwnQNXgPyrh
	29p8HMhlI9lO9ARjL/6p3JXETj26DO3D6o/pheEfZVg4Tge6TlzrgOxuShEbiexC
X-Gm-Gg: AZFdTZe50LOXc2X8CyPQX99gfKZfPZHHq9BRx1Gr0FpTrbWf/sVy5iWiQF+04yQYlX5
	IpFZJe0xIQa+rUNt9D0rrXUfoXGtlxAsJia3aoX1pIHXjNN+wEFk9KOLw6eZoabjmMyb9lGerJa
	z6SfnyE/rivz7bMkDgUN2Nqv7jSK5CfFzmrYRKt/jzKCCIGWBcWULtB6x2oPY5ETvr7yuFKTn1V
	Hb9LyNFIay4lfnIhd0z3D/qlXXtChyd7LMwL1zES8QHpFt8LIVirQer55kqVFXL+d9/bmNaZx8T
	5SRV+zg+4bBtG7pZL/9c5uYiIi+q5Gc1URGyJMjsjiYE9Y6JtnUmcCfk7S8wLfnhGa/C7Y1XHOa
	AN/b2rOGHcaCt6hSkEKUa9OJwpB/jIFlqur676v35PHpP+1R5Wd7/7eNw/9VlnkCyC3mLRUeaip
	JIspIuOs7oWZPtQUD3xHah9kdI+xN65axE1WluNkayJhZLd3krTkZDmuCInsXGUpMLCMvwR+hhG
	EhaoHLM9cPlUDlQHtHbPWg+87+Z/bBdNH2LdZZUewN8+SCatHOs9tOmHCT49eO/6+DzLkvhSTTm
	1nd91rwwM8d76rXgghocOWtY83PJvicogSSdFWeH
X-Received: by 2002:a05:7300:d212:b0:387:46bf:8df4 with SMTP id 5a478bee46e88-38746bfa172mr1903776eec.28.1796326373745;
        Thu, 03 Dec 2026 11:32:53 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672ce402sm124002972eec.16.2026.12.03.11.32.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:32:53 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Ruslan Bilovol <ruslan.bilovol@gmail.com>,
	Pavel Hofman <pavel.hofman@ivitera.com>,
	linux-usb@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/4] usb: gadget: f_uac2: use per-instance feature unit IDs in control requests
Date: Thu,  3 Dec 2026 19:32:14 +0000
Message-ID: <20261203193217.465889-2-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203193217.465889-1-vineet789thakran@gmail.com>
References: <20261203193217.465889-1-vineet789thakran@gmail.com>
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

  Unable to handle kernel NULL pointer dereference at virtual address 0000000000000003
  pc : afunc_setup+0x2f8/0x568

afunc_bind() already stores each unit ID in agdev->params.p_fu.id and
agdev->params.c_fu.id, which live as long as the instance. Make the
USB_IN_FU_ID()/USB_OUT_FU_ID() macros read those per-instance values
instead, and fill them directly from the descriptors in afunc_bind().

This also means nothing uses the feature unit descriptors after bind,
which the following patch relies on.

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

