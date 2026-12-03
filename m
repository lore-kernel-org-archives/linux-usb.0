Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326770;
	b=2XbGnWj07bxb78irk4udZLZqA/PO3TXE0dFFdshSJTfxIcvoYG41nxiJ+kmscc44WXQA
	 VGVxzlAoIln6SFN7hORZxpqIn71tpT+90+SSuw2fZsGLeq09Ic24hZenxHFJrE3QJi/aI
	 dX8W3cFN1aGsyUJu/h9tRVtUBjF4yfl/78ti/AiyPR6YFcApH9G27ugsYcD/O/RXOHwzY
	 +biN1f6tHlhzjf74YQZ9ryVmdYjiUWMSnQR/diuKBJnprsTZXOqqvsFiQPm7gzMAJQqKH
	 D0rL15+ivdIgsyvw4OeoOs4CvRSGjBFKO6lK6HHcamenOCeS1CXJJC1wP53jdwRTSNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5EB0pU1LE41/qnU2hMHgQH23H6GnD5bklH81fckwbL8=;
	b=Li+HSV7/SSnWXirpcqINJoAwZCEE+t28V4gvA+niXPQYeicJeMiWPnM5/VaLtBylVFhv
	 1PwvLuozN5mK5Y53xZRJ9xcg8TfOjS36SzDg3SvkKFbUXgXfcwg9eW19b3EI3Wfn/iaK4
	 rCY+fPqK60JFpsEi7bIPryJPJeqQvLEwdvNEzcDNBrZDVqshlVhCUxEXLHWMOKfkKO4kv
	 te/QSsAXT7stx6UZdULu1uofc6emgHEvDMN+BdWC0EIL/yGnIyKgWE08jnOqHFiEkQ5g0
	 yXCS1RIlJMzlbmQ1s4FSfCCPBRtkimhs8r+RSDGb1/fGCZDd4qAcyjD65ngMakcIPZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MCYdKAkH;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 379B660A3829
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 19:39:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 379B660A3829
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MCYdKAkH
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-921d2f3d65dso2097666d6.2
        for <linux-usb@vger.kernel.org>; Thu, 03 Dec 2026 11:39:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796326769; x=1796931569; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5EB0pU1LE41/qnU2hMHgQH23H6GnD5bklH81fckwbL8=;
        b=MCYdKAkHjj5dDmN5EusG1RhIFbMuZvhJENctKXHODcJPiTJc/fBAkldNFaqWSQW/DF
         5boHzsKKZbh6Vh2CC2IdY0iO8fCiDD1ByYb2G9LhWKCIlzklUPlsJjC9wX/xt5J3Szch
         CkqOhGGTztDqKuxFWh0KwXhpUlTy2NKUshkd0TTCwj1A/9QYiSBL7/HVwR3vXr4B4eJ3
         JXkoaSawiSoCLE1JQ/r0rDQnYY1mdomfiHijcp87uY8GuFkLdeQMpHJEYqIXucl719pM
         WnMp06bjooQfMmVABFPY3tfGCw5XzmyIq7e6dMfjE1Us2P9lZBYsk51PuzElV4cgK1Wc
         SeLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326769; x=1796931569;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5EB0pU1LE41/qnU2hMHgQH23H6GnD5bklH81fckwbL8=;
        b=plzyzA+0pOI2bsDoiOrAZZsu5U4azXrUFjw9qaZcqvaAnCvjrCByrv0WDda6zsZI79
         3uwGHQB9bkbs0Qa9dsNUeH6Q6kOw6uY17vjFRD0Oc8Gb8J4E4SzCr6rsscFXvSeuiIHk
         yha7SmaQ3GNTMHxo+Cb14h/E5L3skEu0mfL/Y+Nyzz5Q+x3Q/vnvP3ZMPlm4B1eWnG2Y
         +yHeI790y+7tniJVanigicRiOK+wkOYQ/7HXC27kax+CFz1s0BTJjmV1YhlVkaKNscuv
         WkIBtR198Q3BTm0cmhepkIUOnwcNunRp6ZodC7DXOGPuu4xQWJ7c77o+LHmediHYWsHq
         OCfw==
X-Forwarded-Encrypted: i=1; AL+hErHORTtgbc3Dmi5MiRO/fXyKSzGPRe6srOVeMAWeuFHmg+Hq3H2lt9COKnidiMYwRavymsWLgSho+pw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9umcZIcpyjpz+PINqBbS1Tz1j6McPktHAwU1a97W7anqOLYVu9
	q2KQ/9zJvIfjwyv7UF8vqEtIkBOdUTwf65Y3AU+c8uEplEg9JNWU3l8/ZpDo2rDH
X-Gm-Gg: AZFdTZdsR5IUrwNzKuWTtVwu5caVUVjxsjEU9mtmDBBtKPqK8LaZInP6FRxYQyK6lsz
	t58XjPHpr7dHNZBxklEiv82SifAHWXCb9iV3HKjJI+HgPcAUA24cZ3JFNoMip/o2YElpygpPiVk
	QPp2aB48hhSkbhfYD/eHiBlX8b5iAhmNe/a7gPAYFZ4gIrmFitl4l69+5Z3Z6gwGs6r1uC/ksjV
	ayyIO7CgwkxQyEdhhI5Rrie0fMom+34+nTkMuVP0g9wE1oHycxz3GzWPY+YWQFKfypiM3vpGHoW
	ujmIdZTBwycx6y2UTALqXEJaX0Ff2XxCz79L4P7V3MP2Z6izi4oHB6l7iZryKdSsiRU4lur4xI9
	htg4owJZmPyzfhhD5UYf9rGXveT6pdCqcSZ0sfIDwgyr7oDYdVjujLeBowUHC+4pvI1yUQHbNGk
	3MqE4vidmJYjvtH1/NA5ZnNJqWID0jlZpL+ea3BUV4rkoquEHKXV6yPicPYp+Tni9JAln/y6TPw
	vQN4MbhNIHKXVwNjx0XBrrGsfFoqSet94ydXIpwTMF1mwZ9x81QaBidLycFkNESCfs8vp/JF9M+
	t7GFVRzJAIIL3BUPMMQwk+SBWyC9QVSjK3ePWqn1
X-Received: by 2002:a05:693c:83cb:20b0:387:44b1:3b3b with SMTP id 5a478bee46e88-38744b13c86mr2500989eec.42.1796326386533;
        Thu, 03 Dec 2026 11:33:06 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672ce402sm124002972eec.16.2026.12.03.11.33.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:33:06 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Ruslan Bilovol <ruslan.bilovol@gmail.com>,
	Pavel Hofman <pavel.hofman@ivitera.com>,
	linux-usb@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 3/4] usb: gadget: f_uac1: use per-instance feature unit IDs in control requests
Date: Thu,  3 Dec 2026 19:32:16 +0000
Message-ID: <20261203193217.465889-4-vineet789thakran@gmail.com>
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
pointers. These pointers are shared by every f_uac1 instance, but each
instance allocates its own descriptors in f_audio_bind() and
f_audio_unbind() frees them and sets the pointers to NULL.

So once one instance unbinds, every other instance that is still bound
dereferences a NULL pointer on the next feature unit control request
from the host. With two gadgets, each with a uac1 function on its own
UDC, unbinding the first gadget and connecting the second to a host
gives:

  Unable to handle kernel NULL pointer dereference at virtual address 0000000000000003
  pc : f_audio_setup+0x364/0x64c

f_audio_bind() already stores each unit ID in audio->params.p_fu.id and
audio->params.c_fu.id, which live as long as the instance. Make the
USB_IN_FU_ID()/USB_OUT_FU_ID() macros read those per-instance values
instead, and fill them directly from the descriptors in f_audio_bind().

This also means nothing uses the feature unit descriptors after bind,
which the following patch relies on.

Fixes: 0356e6283c71 ("usb: gadget: f_uac1: add volume and mute support")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 drivers/usb/gadget/function/f_uac1.c | 42 ++++++++++++++--------------
 1 file changed, 21 insertions(+), 21 deletions(-)

diff --git a/drivers/usb/gadget/function/f_uac1.c b/drivers/usb/gadget/function/f_uac1.c
index 7539817cd407..6a5c00d3a8e6 100644
--- a/drivers/usb/gadget/function/f_uac1.c
+++ b/drivers/usb/gadget/function/f_uac1.c
@@ -23,8 +23,8 @@
 /* UAC1 spec: 3.7.2.3 Audio Channel Cluster Format */
 #define UAC1_CHANNEL_MASK 0x0FFF
 
-#define USB_OUT_FU_ID	(out_feature_unit_desc->bUnitID)
-#define USB_IN_FU_ID	(in_feature_unit_desc->bUnitID)
+#define USB_OUT_FU_ID(_audio)	((_audio)->params.c_fu.id)
+#define USB_IN_FU_ID(_audio)	((_audio)->params.p_fu.id)
 
 #define EPIN_EN(_opts) ((_opts)->p_chmask != 0)
 #define EPOUT_EN(_opts) ((_opts)->c_chmask != 0)
@@ -496,11 +496,11 @@ in_rq_cur(struct usb_function *fn, const struct usb_ctrlrequest *cr)
 	u8 control_selector = w_value >> 8;
 	int value = -EOPNOTSUPP;
 
-	if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID)) ||
-			(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID))) {
+	if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID(audio))) ||
+			(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID(audio)))) {
 		unsigned int is_playback = 0;
 
-		if (FUIN_EN(opts) && (entity_id == USB_IN_FU_ID))
+		if (FUIN_EN(opts) && (entity_id == USB_IN_FU_ID(audio)))
 			is_playback = 1;
 
 		if (control_selector == UAC_FU_MUTE) {
@@ -547,11 +547,11 @@ in_rq_min(struct usb_function *fn, const struct usb_ctrlrequest *cr)
 	u8 control_selector = w_value >> 8;
 	int value = -EOPNOTSUPP;
 
-	if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID)) ||
-			(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID))) {
+	if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID(audio))) ||
+			(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID(audio)))) {
 		unsigned int is_playback = 0;
 
-		if (FUIN_EN(opts) && (entity_id == USB_IN_FU_ID))
+		if (FUIN_EN(opts) && (entity_id == USB_IN_FU_ID(audio)))
 			is_playback = 1;
 
 		if (control_selector == UAC_FU_VOLUME) {
@@ -594,11 +594,11 @@ in_rq_max(struct usb_function *fn, const struct usb_ctrlrequest *cr)
 	u8 control_selector = w_value >> 8;
 	int value = -EOPNOTSUPP;
 
-	if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID)) ||
-			(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID))) {
+	if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID(audio))) ||
+			(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID(audio)))) {
 		unsigned int is_playback = 0;
 
-		if (FUIN_EN(opts) && (entity_id == USB_IN_FU_ID))
+		if (FUIN_EN(opts) && (entity_id == USB_IN_FU_ID(audio)))
 			is_playback = 1;
 
 		if (control_selector == UAC_FU_VOLUME) {
@@ -641,11 +641,11 @@ in_rq_res(struct usb_function *fn, const struct usb_ctrlrequest *cr)
 	u8 control_selector = w_value >> 8;
 	int value = -EOPNOTSUPP;
 
-	if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID)) ||
-			(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID))) {
+	if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID(audio))) ||
+			(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID(audio)))) {
 		unsigned int is_playback = 0;
 
-		if (FUIN_EN(opts) && (entity_id == USB_IN_FU_ID))
+		if (FUIN_EN(opts) && (entity_id == USB_IN_FU_ID(audio)))
 			is_playback = 1;
 
 		if (control_selector == UAC_FU_VOLUME) {
@@ -693,11 +693,11 @@ out_rq_cur_complete(struct usb_ep *ep, struct usb_request *req)
 		return;
 	}
 
-	if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID)) ||
-			(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID))) {
+	if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID(audio))) ||
+			(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID(audio)))) {
 		unsigned int is_playback = 0;
 
-		if (FUIN_EN(opts) && (entity_id == USB_IN_FU_ID))
+		if (FUIN_EN(opts) && (entity_id == USB_IN_FU_ID(audio)))
 			is_playback = 1;
 
 		if (control_selector == UAC_FU_MUTE) {
@@ -742,8 +742,8 @@ out_rq_cur(struct usb_function *fn, const struct usb_ctrlrequest *cr)
 	u8 entity_id = (w_index >> 8) & 0xff;
 	u8 control_selector = w_value >> 8;
 
-	if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID)) ||
-			(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID))) {
+	if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID(audio))) ||
+			(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID(audio)))) {
 		memcpy(&uac1->setup_cr, cr, sizeof(*cr));
 		req->context = audio;
 		req->complete = out_rq_cur_complete;
@@ -1452,7 +1452,7 @@ static int f_audio_bind(struct usb_configuration *c, struct usb_function *f)
 			sizeof(audio->params.c_srates));
 	audio->params.c_ssize = audio_opts->c_ssize;
 	if (FUIN_EN(audio_opts)) {
-		audio->params.p_fu.id = USB_IN_FU_ID;
+		audio->params.p_fu.id = in_feature_unit_desc->bUnitID;
 		audio->params.p_fu.mute_present = audio_opts->p_mute_present;
 		audio->params.p_fu.volume_present =
 				audio_opts->p_volume_present;
@@ -1465,7 +1465,7 @@ static int f_audio_bind(struct usb_configuration *c, struct usb_function *f)
 			sizeof(audio->params.p_srates));
 	audio->params.p_ssize = audio_opts->p_ssize;
 	if (FUOUT_EN(audio_opts)) {
-		audio->params.c_fu.id = USB_OUT_FU_ID;
+		audio->params.c_fu.id = out_feature_unit_desc->bUnitID;
 		audio->params.c_fu.mute_present = audio_opts->c_mute_present;
 		audio->params.c_fu.volume_present =
 				audio_opts->c_volume_present;
-- 
2.43.0

