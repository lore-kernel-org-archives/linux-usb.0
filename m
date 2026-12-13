Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159268;
	b=OkiphCMj+qTAbdHMVZdek0Xoe50xPmhQwRY4EKTETuO5p9cn36G927M+x+2D8tU2BVlQ
	 mMIH/qtKS0CxDcycVU/qG+NNyJDT0yef5G1ADuRyowL6grwrDejWc6YeJ+rAhohNSAMh2
	 Sb0IwkwaW5O4wR1vCT2JROBVoyQ1lApJ1MuV0v1iamiIWS93ORQpeJowpVUEgK+f6nsaj
	 S6r2kPJYHtGa3gaV1n3kbV3Rpdb86KZTu3u/URSUQSGLahGuxNLqsmZt2utok5rOxRq8J
	 S8yHxe6M1VKglSGKGx7VU/ivI4wB3KydgkM/xNysTngXc23ygY3lbEt2CHi3PuL7Qmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UwwN7u/xHa4gFaWRA8jvf7kDKYK0SKdktuwo8n1WQlE=;
	b=f2IEw7re9/1Koc4ttTpD0XcFi57DPFgWlzet3nLDSdhOwlesz0jyp5b2PqYaQKAhJgBF
	 uigqEE7NyXknGxeE3SgrimOqLjLDNrhKEHglab8rFGBJ7C8h+o65OQKHRojL3L5st9J1w
	 vWxmroXZZJ+Uo9TvDwmk/xGwL+QAssT2laHOPo/S86aCppcHO/gvBt2ehI5t1oVbNkDhi
	 MrEJnIfzQGvmR5lmpmHuAE2AtCW8NQLSfQ4+55LgKrMt8y9iZy7NZFIK0LptpSfauSU7N
	 3sir9u+GN2064L9VDl1KMMsuV50cD57vdDyRvaNxWRPGLCOfNGyE2ffwt8RJZRtBlWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qAgRDk4H;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E752F606A327
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 10:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E752F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qAgRDk4H
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386ab9ab619so3826233eec.1
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 02:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797159267; x=1797764067; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UwwN7u/xHa4gFaWRA8jvf7kDKYK0SKdktuwo8n1WQlE=;
        b=qAgRDk4HaB5G6hAvYQYJdeXzFUtwrWyCvWVVxaEqvOMrzr2Bc6bixqCnIphjVBXZGy
         /8FtMG5nf2P+PW0zwkl4PxEdWtGowvOOX99Redwrk/hMAhwqB+ajvGcjBqISc45xgKEH
         5P6jD7iinnKmspv72cQ4dJFO4NC/tI1sMygcNv7AR0L7QwiAhK4TAVv8NjctEvPaIEFM
         g7cudxHzC615ZjHr0Uxu8jWAh3EI3rVl6ownCv4r8Ssu4wAUO/19IAhK6v5BQA09itTw
         FlYOu8PRwgullOnfHdEZ29gcINUx6HDCMFsXGcVon7FFKn3VGMJRiYbbbNnTqHVxMxa3
         A80w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797159267; x=1797764067;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UwwN7u/xHa4gFaWRA8jvf7kDKYK0SKdktuwo8n1WQlE=;
        b=KmTvUEuPB8ZHUPElxIxjKPbmJ9V03tkJ05HLIwoedGk51jCN9sCRFtSzv3kmxOE2xB
         zCsaV0jDuEMZeKDzBzzjN/WDmMpqs+S6ne0DW9/CuMN6UQxmvdzISR+atae9MZ4HqciW
         sbw4tUFIRmvG1rQEht+KouT0YLDY0cfNiDCN8y7RH8bg/8E9kmq0rDay7PqVwwIpJVrI
         maWOn0btukUHJuFJZoenH7WgHLwTsWrq1Ucy89u3jzZwKjK4QlkyyGyA2vU/OCzqZkdv
         FNioc3x0uYE3PJQpg90LU+9TelWXWasq3uyudf0SlWabaSja/F72hbPTv7jlVSGL1GPl
         E9Tg==
X-Gm-Message-State: AB4q+uEm/8A6g+ltHJn9Fx1d90Nr+aStuL2LdJRNhohhf5QEhaf9CQPT
	BMI+ijA7e5b5z6CPLzUVkMgSkehpW+0b9sDICf2GUpHEdSRVaL/CxAUo
X-Gm-Gg: AZFdTZc2z15DWvy+WvyplqjQW77Yq1NHJGRuhp9DEI47s9evVW7nW0Pd4dUvvKmjq+x
	EbJ58b0Y6wcpxnD2ECsE7SIhTZbBOF7utkG5BCDqhDXhHMTLQL7OKLlSd55w9205sx4CpcqqWYm
	LsYhxw7Y88zmgMa7FFGI0klYmNCdGukD81e0jfNxwFHxAX8X6mZlzkQP/F0awboypPQ4zJUGo3b
	MX7aNcHDio13HibjvXSyHQ98BTJb7yHYQm4MEbzqieT5HFPnGmaUVOcpfLCXvgMc9fXwCCNIf6p
	kd2tWzclIM75GMhaFKGZahfl5PW/1c69nGBC+RfAL1CoEmhiitcCnVbx1HhoiNtF9rPMsgcKmG9
	UH0sd/bFDob4+pF/h27YWhlSHSY2tDw3HkukaWSGiWbJRId35j2q5MQFwU6zcRvj3GTEFRhJzXm
	BozTsw1e1GVuJXawzBxcWhRYkUTngRpnkJb5XCXqxG/AsDlaVZxPMc59NPCRSeA+T5JRf6w0Byk
	yV8/8NYL8HZ4WEXPbb3/Cpi2MWg7fpMIZS//P3uyhwr6QWTad+hGIQYpDRN+6nMRMF0164GwQlO
	xq/dmVswUCvfneGOEZNtqkkCa3NSSXXTZ6CNBzr6
X-Received: by 2002:a05:7300:e402:b0:386:b070:6f1c with SMTP id 5a478bee46e88-389f63830c1mr5502936eec.21.1797159266962;
        Sun, 13 Dec 2026 02:54:26 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm29833872eec.14.2026.12.13.02.54.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:54:26 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	nkapron@google.com,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] usb: gadget: uvc: look up the string ids of the function at bind time
Date: Sun, 13 Dec 2026 10:53:53 +0000
Message-ID: <20261213105353.239790-3-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213105353.239790-1-vineet789thakran@gmail.com>
References: <20261213105353.239790-1-vineet789thakran@gmail.com>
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

When the function is linked to the iad_desc, vs0_desc or vs1_desc
string in strings/<langid>/, uvc_func_allow_link() stores the id that
the string has at that moment, and uvc_function_bind() later uses it as
an index into cdev->usb_strings. String ids are not stable, however:
gadget_language_string_drop() renumbers the remaining strings of the
language when one is removed, and the usb_strings array is sized for
the strings that exist at bind time. After another string of the
language is removed, the stored id refers to a different string, or
past the end of cdev->usb_strings, so bind reads out of bounds.

Store pointers to the linked strings instead and read their current ids
at bind time. configfs does not allow a string to be removed while it
is linked, and drop_link clears the pointer.

Fixes: fe625755370b ("usb: gadget: uvc: Allow linking function to string descs")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Tested in QEMU (arm64, KASAN) with usbip-vudc: link the function to
    strings/0x409/iad_desc (id 5), remove two other strings (iad_desc
    becomes id 3), then bind. KASAN reports a slab-out-of-bounds read in
    uvc_function_bind() before this patch and nothing with it.

 drivers/usb/gadget/function/f_uvc.c        | 11 ++++++-----
 drivers/usb/gadget/function/u_uvc.h        | 10 +++++-----
 drivers/usb/gadget/function/uvc_configfs.c | 12 ++++++------
 3 files changed, 17 insertions(+), 16 deletions(-)

diff --git a/drivers/usb/gadget/function/f_uvc.c b/drivers/usb/gadget/function/f_uvc.c
index 76cb5b804030..5ebccf669c30 100644
--- a/drivers/usb/gadget/function/f_uvc.c
+++ b/drivers/usb/gadget/function/f_uvc.c
@@ -798,13 +798,14 @@ uvc_function_bind(struct usb_configuration *c, struct usb_function *f)
 		goto error;
 	}
 
-	uvc_iad.iFunction = opts->iad_index ? cdev->usb_strings[opts->iad_index].id :
+	uvc_iad.iFunction = opts->iad_string ?
+			    cdev->usb_strings[opts->iad_string->usb_string.id].id :
 			    us[UVC_STRING_CONTROL_IDX].id;
-	uvc_streaming_intf_alt0.iInterface = opts->vs0_index ?
-					     cdev->usb_strings[opts->vs0_index].id :
+	uvc_streaming_intf_alt0.iInterface = opts->vs0_string ?
+					     cdev->usb_strings[opts->vs0_string->usb_string.id].id :
 					     us[UVC_STRING_STREAMING_IDX].id;
-	uvc_streaming_intf_alt1.iInterface = opts->vs1_index ?
-					     cdev->usb_strings[opts->vs1_index].id :
+	uvc_streaming_intf_alt1.iInterface = opts->vs1_string ?
+					     cdev->usb_strings[opts->vs1_string->usb_string.id].id :
 					     us[UVC_STRING_STREAMING_IDX].id;
 
 	/* Allocate interface IDs. */
diff --git a/drivers/usb/gadget/function/u_uvc.h b/drivers/usb/gadget/function/u_uvc.h
index 3ac392cbb779..dc2ec6bc7f58 100644
--- a/drivers/usb/gadget/function/u_uvc.h
+++ b/drivers/usb/gadget/function/u_uvc.h
@@ -83,12 +83,12 @@ struct f_uvc_opts {
 	struct uvc_descriptor_header			**uvc_ss_streaming_cls;
 
 	/*
-	 * Indexes into the function's string descriptors allowing users to set
-	 * custom descriptions rather than the hard-coded defaults.
+	 * Strings linked by the user to set custom descriptions rather than
+	 * the hard-coded defaults.
 	 */
-	u8						iad_index;
-	u8						vs0_index;
-	u8						vs1_index;
+	struct gadget_string				*iad_string;
+	struct gadget_string				*vs0_string;
+	struct gadget_string				*vs1_string;
 
 	/*
 	 * Read/write access to configfs attributes is handled by configfs.
diff --git a/drivers/usb/gadget/function/uvc_configfs.c b/drivers/usb/gadget/function/uvc_configfs.c
index 131981bdd624..433c6cb0b10c 100644
--- a/drivers/usb/gadget/function/uvc_configfs.c
+++ b/drivers/usb/gadget/function/uvc_configfs.c
@@ -3499,11 +3499,11 @@ static int uvc_func_allow_link(struct config_item *src, struct config_item *tgt)
 	mutex_lock(&opts->lock);
 
 	if (!strcmp(tgt->ci_name, "iad_desc"))
-		opts->iad_index = string->usb_string.id;
+		opts->iad_string = string;
 	else if (!strcmp(tgt->ci_name, "vs0_desc"))
-		opts->vs0_index = string->usb_string.id;
+		opts->vs0_string = string;
 	else if (!strcmp(tgt->ci_name, "vs1_desc"))
-		opts->vs1_index = string->usb_string.id;
+		opts->vs1_string = string;
 	else
 		ret = -EINVAL;
 
@@ -3524,11 +3524,11 @@ static void uvc_func_drop_link(struct config_item *src, struct config_item *tgt)
 	mutex_lock(&opts->lock);
 
 	if (!strcmp(tgt->ci_name, "iad_desc"))
-		opts->iad_index = 0;
+		opts->iad_string = NULL;
 	else if (!strcmp(tgt->ci_name, "vs0_desc"))
-		opts->vs0_index = 0;
+		opts->vs0_string = NULL;
 	else if (!strcmp(tgt->ci_name, "vs1_desc"))
-		opts->vs1_index = 0;
+		opts->vs1_string = NULL;
 
 	mutex_unlock(&opts->lock);
 }
-- 
2.43.0

