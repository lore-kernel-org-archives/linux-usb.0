Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556830;
	b=D3ERRpT6TiNavkTR1pl8kv4KOJNHc1SNqI7MXL6LfnpMrqjdzV88EaZXJxeYEgVDOSXJ
	 Y+AgG1tMdCsQysURGOGIf1svOGHngVWialRPg6jDLmmbmvB5ZB09gSRA0A7d3Nru2/7U+
	 vAOtgdz1LsfovvzRPSZhbVsDbuo1HT2nEX5zLLhRpoopIhNwm5pVIZMD/0I5G49GLPBHo
	 svaJtBjA/09Cy8yODbzfFqt9t+rP45RDo9dASNmyCgtD4b3LZfbyLKJxwR0JZvONO03Yu
	 jbDabZGK8QsvLbXV30fewPuzXjkABmYqk07NijyxZMxgQoZJhhd/2+eC4ryQn8GYYBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dj6e7ySapAladSPUn/QzhnaPJU+xej/zg5bwzsb9qSU=;
	b=2jaDHwmyzb3EAbm5DCNyLv9lzowymkd9JLMhVBbLh/5Z4wwe0uaGdil+Ys6RpUCUg9Wp
	 cmgL7XZPMuoQuL5xdDP+THqZYwSn8CW5awb2MBaGDQL8e985/wLeYNUraokg5LQrbrT+b
	 jHXiQa/Db2Dp7PLu6bfg7gd7ypYLxBHZk2/Afm9adhRp/lXwVawlOTwwwyOZokp0RWyso
	 iath2swCfjoWWuT6GEiCTZ7AbU7ac23ODAdoXPwHmFl2zfged6E73iUTBSMFR3k/T3f10
	 Nm8Ptt1Ts7+fT8Zfa/JkqxKTqBDYTPKPpe4KZBtWqe9eWVOJdXM5XZIwPCT2nR6IOLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mqjefTir;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3A4E606A321
	for <linux-usb@vger.kernel.org>; Sun,  6 Dec 2026 11:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3A4E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mqjefTir
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5e3f5d4b7so421532c88.0
        for <linux-usb@vger.kernel.org>; Sun, 06 Dec 2026 03:33:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796556829; x=1797161629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dj6e7ySapAladSPUn/QzhnaPJU+xej/zg5bwzsb9qSU=;
        b=mqjefTirN6DgzfuCSScMfq7vwBkl62O+Od69vsGIekrpFRXKFj195ZssYgyUC1PBNe
         HBIeC2IdIraPvH4y+YMmc+sxxxJh1stKwGdDpzYwE8LdzJPVqpA1E4KRIISTv7BLYU+s
         da8qsEeKA6Am5zqzDB3k/gOIhu9WPg2HeaXovGsRrWvTv0aZ2CeG4LQePpBr85T95xIx
         nY3QySWCt2nkYDy58IgP/DosNG1jLLt1Eau4bRZZ2ylfEADaSFDHpAHcEGG0WlG/FKng
         HM+Q/Jmn0nSRrVzD93hG1DrkDPjKYRJA9YGP0Fx3DaixcN4OjzUqTXxOfDNLCY0HhD+h
         7YwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796556829; x=1797161629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dj6e7ySapAladSPUn/QzhnaPJU+xej/zg5bwzsb9qSU=;
        b=Yg6KGxXh/v6Q+NRqkj2HNyPcCoM9pGisOFL8qWZ91GE0X+KaW1Enyuzf0BTDtt6/Iy
         IyJtF1izzViAxdvklRBxzBqYwWM3KNWD3SpU6V4XDZx0O/kF/OEpGTf9Na/lI0EfcovJ
         +b9RCB9IOaqwifJgVoqjtwYXqun6Ic2HwLLUs1Qz5qOqO+iU/Tann423hB2La//qoGPj
         +Oeb1pXGcszbWtOmmPXVFSmfBaDxwML1CSdJaUk0glI3YpqPUx5F4Qi/MZSUvDenW/8h
         9JwQIlW3TN0mtxyoeqVdgLFBUYqsH7Z/vD9pN+XPeQ/4F5BjIgmAPzT6e8n+MY2bNxos
         rF6w==
X-Forwarded-Encrypted: i=1; AL+hErE6r9YwodfAM2REi8kzTG5Bw22wfsNCi5oKDn1EfEAlYB1GSQVLqP57QKuEYFjXvt04rvO4U0GvM4E=@vger.kernel.org
X-Gm-Message-State: APuU4Z81U7eeJZhwt9yIm+0+KS5r5ig7olMYuqJLZ+sRje6Sbl0sfwHj
	LGRjZtCsJAOJABeh2sc51Z+89DZFJf+yw3U67h50B18mLH5Q2A2JDiiIIqYGd9Ef
X-Gm-Gg: AZFdTZfZdpi7K74Ui5ROU1aGFV8jmNVITE3UkMvIvpjnFKPe0sui85oV3N190tBGzFp
	NMG8CfZrfYmXapvDTrGevZg7z5Q9pG7OlLTG18c51GFX0hIgjjg47S77yCzE8Or9uYAG1FaYDf6
	qJg1bortxi+p4ooUrQ3v7Yki0ULKCrcI3eww3ch+DQFuDYkbuNmkIsJom8b8dW+MpfrjuIe8p/C
	SBg4FdfGd8SCo46fjtB1BQYyUiOP2T8FR6bHKulyJJBZTofLwIb/N6kxMI5HrmQFpBXDv39JHaq
	HoDZu/9sNAlKCR8FwkTu/oJJxKkrhp4ftL/Uk9DbvCfS5CXLHLQzAc5nFJ27stTgxItd5Q1CoSv
	mnRaE/WAsePUslLsv5fIhBc/TXEbpIojOlEgC0LpGwvhLFpfVoK5sB/G9z9i87kzv0ci1/RWPZK
	dg8AhPz0qm16vevahuqmzZEKUMZccugOip9T9OiwjS/hJmkYL9sSzeDE9+K1Ye+hI2LbxIavP/T
	F/dYtX8MrzCs0B7UEqy6mCcUQ0xE7MrdC8zh5oDxslUIgqUmvyD5LT5TskfU918gLDF1hTrffc3
	i+dR0bIXWyXJ5JVgCikT6w/bw5a4L0aP2WagrTelMHH5U5opvVOJpr5n/JBdXg==
X-Received: by 2002:a05:7022:f903:b0:190:716:4822 with SMTP id a92af1059eb24-1b5d70d733fmr6871544c88.8.1796556828848;
        Sun, 06 Dec 2026 03:33:48 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6480265sm26512724c88.14.2026.12.06.03.33.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:33:48 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Ruslan Bilovol <ruslan.bilovol@gmail.com>,
	Pavel Hofman <pavel.hofman@ivitera.com>,
	linux-usb@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 4/6] usb: gadget: f_uac1: use per-instance feature unit IDs in control requests
Date: Sun,  6 Dec 2026 11:32:53 +0000
Message-ID: <20261206113255.91550-5-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206113255.91550-1-vineet789thakran@gmail.com>
References: <20261206113255.91550-1-vineet789thakran@gmail.com>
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

  Unable to handle kernel NULL pointer dereference
  pc : f_audio_setup+0x364/0x64c

f_audio_bind() already stores each unit ID in audio->params.p_fu.id and
audio->params.c_fu.id, which live as long as the instance. Make the
USB_IN_FU_ID()/USB_OUT_FU_ID() macros read those per-instance values
instead, and fill them directly from the descriptors in f_audio_bind().

This also means nothing uses the feature unit descriptors after bind,
which a later patch in this series relies on.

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

