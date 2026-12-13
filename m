Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797164296;
	b=CIttSXxpw1NziV6iSE5w7DPBlGrxgwEyL88r8KM5ElPagtX5lH3aPjSUYoEUUH6VC+O8
	 gguFA7MjEEP2zA+QAdrmeSe0dqhRai1xvZG7n3qX8WWhuK6qSYInRJ1ZaT1Z7jehY9e+L
	 YgA6EX4WEIvBf0gh54VxMSfonYI9/IEAMQl5xWJcmB1x/lskPAUjpjakNEGyY8TSLzGez
	 ulmAFHM8htAoAotLmJCfwBX9EH4U6MkTkXjY+8Or7GwoURHk8XMwVl4VJD94neYMeMo+m
	 7mDBO2HTuIh+QYyBkOiEHaJgif6BznZFRIUc5FtNob0vXOinku8VgfAb3GffAUQzklA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797164296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZdlwfP/EUdfi6CqSXmzqkU9yB92cMAIBsF2hTgcXd/Q=;
	b=0LGEtMKLG6Hsb+spBDoLKUWnjqNMb416WEcYmfBPjRtca+hJ1bKpYxPHSrXItbmx62L2
	 Rxc+Jaj9wvWKEPrXKfVpA5hdZY3+9qbRnxcystdh8dRgDlIgkA9Hg8FQT+gp9VTRD8DqL
	 Tk2XNcCJN7FVWWlUfSnPsJ4gOSqX9bJKRMTbzZYWfB97h4kTQyBkg7iWXdWSoPh6py1g9
	 mkhNEfe+x1avMDK2nTZNwT8V/D7CbkeT21ovoCIodxRCx1KuKjve38IQTdQZQ3dlJ/LK8
	 6Rxa+zrwoIdV7p6mbZ2vGNbP+hNKXE6vUFyyfneTD7F8COopptSudyeKM3G+NSbiDkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="u348rcB/";
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44883606A31D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 12:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44883606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u348rcB/
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3869f03af6aso2653321eec.1
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 04:18:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797164295; x=1797769095; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZdlwfP/EUdfi6CqSXmzqkU9yB92cMAIBsF2hTgcXd/Q=;
        b=u348rcB/nCLh0VwYs13E6KXYgnw0n9IQUK1pGMOO7iRBSpHdPywiAYv7IxGiyB4tTv
         2NCj2ghGLbCHI5A0ssfm1Cyfr1CUk5FEQl15N1LlNGgXzSphdqyw1ECSt9wLXOlWABZD
         EUtGo8YT2kK5lJXIt98vnxSYJCtySJTACrR4XQa8YtH/C4Y52I4TXg/7JfIM9hRKXnqh
         miI849Dkrx7q61RrjcrM/kDGEzO1ZV0ERPBkCGjiCShkxNE1F5Rm7eMdqjFN58QYZjAN
         RyQ2ahbzzMuT3shYEP3wVP7PZaaet3KdLe2TwaXpt/fASkfCJWnPTGZiVHMwUdpeBDUt
         jMJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797164295; x=1797769095;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZdlwfP/EUdfi6CqSXmzqkU9yB92cMAIBsF2hTgcXd/Q=;
        b=YmSdDcTFWZ3ZZaAs4wmsYaPardUl17+vkB3rwRanu1xLhhE9qCUWPI8oAr1RWjQwcq
         gwSsmdjsIJVmtWbZuFQiVS7xGvGraJFI/x9BgVYUvg6DT5GtYTIMyI9iITMWwwZUMAIH
         +FMpI6q6RyFxTQOIZHk+FtmXGo7FNWq3DaqaWju4zOtWrCdpilkJBfQjr7LruqZmPBBK
         xp9m+XJf4e0Bl+tSx0QHl9A79d0//GE7ZmqxWWhvTS0sIASpj02RlbhyhUbPNEJMOKvL
         GD8CZVDTGwhMWWfnArJUxZFquq/4dTwvoTNKal4vaPo29ZfpC5ayGHDea2pS1lx8f85N
         CMaA==
X-Gm-Message-State: AB4q+uF5Ti/WvQJWEgAwLIYg/v1+5b+aWv3rdDbv5J0Srr5KyXqisFrT
	VblHOzd5JNfwsmfWjEUxQ3SXS0CXtC+V77L00WSALyznUmqqTMzNrljY
X-Gm-Gg: AZFdTZedEF/KpVnPey/iKNkcNJkfWnhkqDfl1zGx55f00xa+1ybUkgnq/l7RHGKMsFg
	Ca/W0cxZd2iC+EEV1rb0Ax+zcGoVSAubHYWZ/U9yIdpNpkbKPIoE9zoirqUlMNxcmL0U7iiTXCH
	BA8utwHEHnAFYQbJdosDguTOoyVErt3FbDkoIqzPeA+DP67V1Jk6/HfT0vrDGfG+iwOp2d2HtIx
	LRkT+BS+zaAe/PB7afvYdMILAsWZp71lbMpbIHTD1YFDNJkbh1Om1w0sIGUQ3q+Hufm9/UxzqyJ
	hSpEGvRbii00i3ZS7vg3pY+meUndzc68jKTb7kO9LSb9GCD1F3reEV/LdNmeyn9bXgRM1ZYh/5p
	1UG3fGWzEXMaugHhnGGHeXdr0B4V++ufGySf33iGDqKAJBr2gwbsg9B5DwbcdbsTTLMg+h0nLbR
	a1ICM1pM+pIwJNmhT1VCiQGfjJL7eVJSUueFDAtOd+8fxWDV5PGWtCQeiDn0fFVW8uQCfQ2SAAM
	jmtPVEG40kycmV3Lgn2f0n99S7L2hAoF4dk3hHD9ZlPVyYOL06HfIgB53Vtafe00NyVqHZtOlvM
	OcftlKV0Bj4XQtlAXZ2gHLBFZd6irTxKiydMYVwxBOK9
X-Received: by 2002:a05:7300:cd93:b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-389f4bf1d10mr6107195eec.4.1797164295256;
        Sun, 13 Dec 2026 04:18:15 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm19914945eec.25.2026.12.13.04.18.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:18:14 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	nkapron@google.com,
	dan.scally@ideasonboard.com,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 3/3] usb: gadget: uvc: look up the string ids of the function at bind time
Date: Sun, 13 Dec 2026 12:17:23 +0000
Message-ID: <20261213121723.416792-4-vineet789thakran@gmail.com>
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
is linked, and drop_link clears the pointer. Read the pointers in bind
under opts->lock, which allow_link and drop_link hold when they set and
clear them, so that an unlink cannot clear a pointer between its check
and its use.

Fixes: fe625755370b ("usb: gadget: uvc: Allow linking function to string descs")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Tested in QEMU (arm64, KASAN) with usbip-vudc: link the function to
    strings/0x409/iad_desc (id 5), remove two other strings (iad_desc
    becomes id 3), then bind. KASAN reports a slab-out-of-bounds read in
    uvc_function_bind() before this patch and nothing with it.

 drivers/usb/gadget/function/f_uvc.c        | 21 +++++++++++++--------
 drivers/usb/gadget/function/u_uvc.h        | 10 +++++-----
 drivers/usb/gadget/function/uvc_configfs.c | 12 ++++++------
 3 files changed, 24 insertions(+), 19 deletions(-)

diff --git a/drivers/usb/gadget/function/f_uvc.c b/drivers/usb/gadget/function/f_uvc.c
index 76cb5b8040301..386e030e1e0ce 100644
--- a/drivers/usb/gadget/function/f_uvc.c
+++ b/drivers/usb/gadget/function/f_uvc.c
@@ -798,14 +798,19 @@ uvc_function_bind(struct usb_configuration *c, struct usb_function *f)
 		goto error;
 	}
 
-	uvc_iad.iFunction = opts->iad_index ? cdev->usb_strings[opts->iad_index].id :
-			    us[UVC_STRING_CONTROL_IDX].id;
-	uvc_streaming_intf_alt0.iInterface = opts->vs0_index ?
-					     cdev->usb_strings[opts->vs0_index].id :
-					     us[UVC_STRING_STREAMING_IDX].id;
-	uvc_streaming_intf_alt1.iInterface = opts->vs1_index ?
-					     cdev->usb_strings[opts->vs1_index].id :
-					     us[UVC_STRING_STREAMING_IDX].id;
+	scoped_guard(mutex, &opts->lock) {
+		uvc_iad.iFunction = opts->iad_string ?
+				    cdev->usb_strings[opts->iad_string->usb_string.id].id :
+				    us[UVC_STRING_CONTROL_IDX].id;
+		uvc_streaming_intf_alt0.iInterface =
+			opts->vs0_string ?
+			cdev->usb_strings[opts->vs0_string->usb_string.id].id :
+			us[UVC_STRING_STREAMING_IDX].id;
+		uvc_streaming_intf_alt1.iInterface =
+			opts->vs1_string ?
+			cdev->usb_strings[opts->vs1_string->usb_string.id].id :
+			us[UVC_STRING_STREAMING_IDX].id;
+	}
 
 	/* Allocate interface IDs. */
 	if ((ret = usb_interface_id(c, f)) < 0)
diff --git a/drivers/usb/gadget/function/u_uvc.h b/drivers/usb/gadget/function/u_uvc.h
index 3ac392cbb7794..dc2ec6bc7f581 100644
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
index 6e12be2450a93..a6d098b55e66c 100644
--- a/drivers/usb/gadget/function/uvc_configfs.c
+++ b/drivers/usb/gadget/function/uvc_configfs.c
@@ -3505,11 +3505,11 @@ static int uvc_func_allow_link(struct config_item *src, struct config_item *tgt)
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
 
@@ -3530,11 +3530,11 @@ static void uvc_func_drop_link(struct config_item *src, struct config_item *tgt)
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

