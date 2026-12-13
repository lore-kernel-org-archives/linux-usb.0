Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797164290;
	b=cT7+f8MOtImBh0GZsgNIE8sJvcfjPsgcRgfIakBrcZx4uR5VZxyjtd2UDe8yBgZ2La6r
	 gqolKJYeqQh9MK5oBpL7ufhmkoGdBXfl2VB6zO9MiSr/cDwCg1QEb9DkWKlTOrI7nztMa
	 s+kHWgmi9JO2cSvbnjHT67DkqEP9i79IV0J+brDa2hwHs2cXLZnE4flwXWO3FWumsQ/8k
	 X6LY/autMbEh4jPFYAU2wNqLxXEyv5VFQ15O+IOxyuVylIA+APIi080EhomtZ6M1nrBYV
	 3cCo3COFajSesI1s4icNKHOs/XihEKMhQSb8lFeg0NEOOcymQFsajzMDA+QzP5H+5vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797164290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=if9Fp64nHgRavfaCLpcQOpBeP3LnQKyhWuUcZQyBWn4=;
	b=SD7VKPcMfN3NAy+wmHnqEP6HOWerHj7khJx19Rlyc3/nfZQfs5CBjxzSy8tP9Q1l1Jyb
	 m5D4tfYh1wQvzz8ceGPjl0Lfm6kkQ0UNOTrDWElaRfYSP+LNK1lnFvjIDfLBWjFULM/U1
	 a9X359jrSI6hfhKT3NrDdO09fUCIYGF+8umUPYZI+N6jPeAlYqAbxEQzoV+x9KTtPtb0Q
	 NKhPhNiRLT8z94Dhnw4+v83kQ6LFDLzU4TK1MeKmcJkKtsppT+iL5VF0f/wqtvKC4e/c3
	 InIndzfgxKqUp0sc47YQtBZbOPcLk3kiI2czWmFqM8Pk31Xskd5ERHAY8T1d1hwKS1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vgMCeKG+;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67370606A329
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 12:18:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67370606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vgMCeKG+
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386bd881d39so5228861eec.1
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 04:18:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797164290; x=1797769090; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=if9Fp64nHgRavfaCLpcQOpBeP3LnQKyhWuUcZQyBWn4=;
        b=vgMCeKG+VWxJN9FoSRgL308ry6ft5ac+qI92+lVWtmI1TxzgNF1HdivTzQl8fCaO+J
         FunJjnAOPprVPtTgATJMQFSeu+VKLmtVAAVZNLbG865E6YG6qmtwGyWWekOpN6lv5bex
         LSYIGSrzekmjAhGi7UdsM/S/OukWcpPo3ZWyNiAQabTP4tglH1Lwayixkvfr3REGg5ww
         PeUuw3vH5OzhA9C0AYC7lUVdoJkLZgMTeLE8ZeF4IDgR9JgnWXkakou58qCBL13FA0A6
         /KJKAu+GgBGSfEuCbeAxdyenf4qV48DSrqxQ3/ZzfQ6L6OkN3MaK/FUqk2a/rSwgrLDL
         m2QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797164290; x=1797769090;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=if9Fp64nHgRavfaCLpcQOpBeP3LnQKyhWuUcZQyBWn4=;
        b=GfudtDo8aTCGxj2zMEWqeZGWGHjGDHbAh97AvaiNtBDaLxt3h0xKa69M8SXD1FO+o6
         9ORqBgopHSy1chd/DMnLyPZpLdS0o6EZlfNSMq8xp0Ij1nH5n6F84/WdGc1alffi3Lor
         N8mUHBZRgUmDHz6xP6/0kah3HeSUYynfh+0w9Qdkoc/tohzRClqD5pTB+dfX4NCpaz5W
         U6jg5x+Nqqtjad3H63ZsYuPmLJy59ijmh6etE5ZSfT/w14kbk2p01LS5aGezfqFBk774
         sQbEYHvR5+qhMVFG5HcPX/qLAqRZsb2klmxez+gHFD4uqo6lWtL3B0UE1sxQVQi30gbs
         Ecvg==
X-Gm-Message-State: AB4q+uEwR0g3BF8D5GIKo2LH9U7X7+Sud4aMofSx9PEcKAVlwACl2YLB
	KyUCMekkNlfqlQxscCG6LZMUEDj8yVnwdJzH2efuyBfciZ8ALWPLcDkw
X-Gm-Gg: AZFdTZeQB/QNmvMU/igcKe17N3AjFa9YXk1Y4dZsG8VrRQJPf4/ejgee2eouJmVKFZS
	4jyZUYo6H3FEsLVCh/2D0/hER/7WLsfnOtcxCJQ2+bRmAnBcgScWV1QUSNElc+xanE+WR9ig4hU
	4ClO3ZjhPsKxqgkImfkvUBEeHYJCk9kb6oTv5fHmdgqi33DKhBUQ6hIcPPpl8RSqxFmydqhvKiK
	LuA5jJ1X58K5Mcnx/bxO6yd1lsWsw4Jy7Ps0D6J9aUjzCGpagMYWhnsfjLI0BUAxpg0IjXofAnV
	FqFKMxe5MiE/B8bkEIWKyzlxdC7ZXR8XOIIZ3V/nslw1vbuLkFkeF+WYe1bR6n6d6FYiGsS8jgT
	KJVYRAI5nh5jF1RGgu5ArD0Ri9hYk75RtTkP/YJNblxZOk4hIZ/5taICXnLl2aOPHm18dIpCKLP
	3cu6LkSNwQLlXVHGJJiUIgQjhA6F3fhwq1DAZuyzCgVnANkns11tK4lWHrlzXZSVYS4wE0DyES0
	Y4T7Rc0uChUR9gU2vRPW+UxuHuChzlnVk+zT3G0EP/OHZB+9AJJnVmQVeqklyOopPbi7UnvsVqw
	kywd1whuXZRULWIzZ4jwCDaJMLrvbVdPGFshTYKkjko=
X-Received: by 2002:a05:7300:7315:b0:381:c532:3d88 with SMTP id 5a478bee46e88-389fc95358emr4900490eec.23.1797164289428;
        Sun, 13 Dec 2026 04:18:09 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm19914945eec.25.2026.12.13.04.18.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:18:08 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	nkapron@google.com,
	dan.scally@ideasonboard.com,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/3] usb: gadget: uvc: look up the string id of an extension unit at bind time
Date: Sun, 13 Dec 2026 12:17:22 +0000
Message-ID: <20261213121723.416792-3-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213121723.416792-1-vineet789thakran@gmail.com>
References: <20261213121723.416792-1-vineet789thakran@gmail.com>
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

When an extension unit is linked to a string in strings/<langid>/,
uvcg_extension_allow_link() stores the id that the string has at that
moment, and uvc_function_bind() later uses it as an index into
cdev->usb_strings. String ids are not stable, however:
gadget_language_string_drop() renumbers the remaining strings of the
language when one is removed, and the usb_strings array is sized for
the strings that exist at bind time. After another string of the
language is removed, the stored id refers to a different string, or
past the end of cdev->usb_strings, so bind reads out of bounds.

Store a pointer to the linked string instead and read its current id at
bind time. configfs does not allow the string to be removed while the
link exists, and drop_link clears the pointer. Set the pointer under
opts->lock, which drop_link and bind already hold when they use it.

Fixes: 08ddd71bf020 ("usb: gadget: uvc: Allow linking XUs to string descriptors")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Tested in QEMU (arm64, KASAN) with usbip-vudc: link an extension unit
    to strings/0x409/xu_desc (id 5), remove two other strings (xu_desc
    becomes id 3), then bind. KASAN reports a slab-out-of-bounds read in
    uvc_function_bind() before this patch and nothing with it.

 drivers/usb/gadget/function/f_uvc.c        |  4 ++--
 drivers/usb/gadget/function/uvc_configfs.c | 10 ++++++++--
 drivers/usb/gadget/function/uvc_configfs.h |  2 +-
 3 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/gadget/function/f_uvc.c b/drivers/usb/gadget/function/f_uvc.c
index c7ce2ce1d5db5..76cb5b8040301 100644
--- a/drivers/usb/gadget/function/f_uvc.c
+++ b/drivers/usb/gadget/function/f_uvc.c
@@ -781,9 +781,9 @@ uvc_function_bind(struct usb_configuration *c, struct usb_function *f)
 	 */
 	scoped_guard(mutex, &opts->lock) {
 		list_for_each_entry(xu, &opts->extension_units, list)
-			if (xu->string_descriptor_index)
+			if (xu->string)
 				xu->desc.iExtension =
-					cdev->usb_strings[xu->string_descriptor_index].id;
+					cdev->usb_strings[xu->string->usb_string.id].id;
 	}
 
 	/*
diff --git a/drivers/usb/gadget/function/uvc_configfs.c b/drivers/usb/gadget/function/uvc_configfs.c
index 8a54a227a770a..6e12be2450a93 100644
--- a/drivers/usb/gadget/function/uvc_configfs.c
+++ b/drivers/usb/gadget/function/uvc_configfs.c
@@ -1112,6 +1112,7 @@ static int uvcg_extension_allow_link(struct config_item *src, struct config_item
 	struct config_item *gadget_item;
 	struct gadget_string *string;
 	struct config_item *strings;
+	struct f_uvc_opts *opts;
 	int ret = 0;
 
 	mutex_lock(su_mutex); /* for navigating configfs hierarchy */
@@ -1125,7 +1126,12 @@ static int uvcg_extension_allow_link(struct config_item *src, struct config_item
 	}
 
 	string = to_gadget_string(tgt);
-	xu->string_descriptor_index = string->usb_string.id;
+
+	opts = to_f_uvc_opts(src->ci_parent->ci_parent->ci_parent);
+
+	mutex_lock(&opts->lock);
+	xu->string = string;
+	mutex_unlock(&opts->lock);
 
 put_strings:
 	config_item_put(strings);
@@ -1148,7 +1154,7 @@ static void uvcg_extension_drop_link(struct config_item *src, struct config_item
 
 	mutex_lock(&opts->lock);
 
-	xu->string_descriptor_index = 0;
+	xu->string = NULL;
 
 	mutex_unlock(&opts->lock);
 
diff --git a/drivers/usb/gadget/function/uvc_configfs.h b/drivers/usb/gadget/function/uvc_configfs.h
index 9391614135e93..8d9bfb70cfaef 100644
--- a/drivers/usb/gadget/function/uvc_configfs.h
+++ b/drivers/usb/gadget/function/uvc_configfs.h
@@ -181,7 +181,7 @@ struct uvcg_extension_unit_descriptor {
 struct uvcg_extension {
 	struct config_item item;
 	struct list_head list;
-	u8 string_descriptor_index;
+	struct gadget_string *string;
 	struct uvcg_extension_unit_descriptor desc;
 };
 
-- 
2.43.0

