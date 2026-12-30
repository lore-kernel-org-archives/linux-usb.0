Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798612121;
	b=Zc9x4Qhb7DfAYCHg4YVHkc9I2a/Pg6UpM0g27lk8FwL5kTeltJzuAiG8UGZuh/D5YoQK
	 e2ucvN6+/JRQ704+SvAZWVgSWxYdX+QwLjwtzE+mRU6qeLMmi3zID9ZlIAstfv5xoXriA
	 G0yqB82K+ZdB8asWC06qCw/GkJgtRYEqT/umAlahOjwySF/daVXsRyVQBDHPW9igZI353
	 0dYcgW2JhZQmf77f+zWI0fYPvNcwkvvtlae0kmIbOfALBJdjpscM1h6vx+YLDGEoVNgxL
	 SG3BlNtuQrlq3EYcmB/2u+Wq6hlNZoOMfjWJd1Au9rjZ8+w4WJFwHy4QC2PxcT2l16Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798612121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=g3coiQqBFYIrOMw1AasdT3MiJ8nWiKgh4uuUdeDh1HM=;
	b=Xhlp4HQFhT5b0hhOklfDRqUEbaive3lezOZqvRAZqD6dCPyFazxnYjJjFfgFrxSS+h68
	 g7helXknlWlLfvDewGDy3XcyHE73vwMD+NZfPNZET2ULZMIlgyzzg4qNvxFad9bsHRDyV
	 ZirBw6iS4qz46wZV670hq0N6BvlTDdWGuAygZ3hd1fFfk8zuFHsntb4xiTRWKXplDjLPI
	 f72spOMjVN+esnBRuPmEnpN85RBZtT5U/wl0jVL36aBQ0PUyE9wZVOt7vdSfEhKA2V/4M
	 OQmoO5ZmU7dTjHcXj14IBSISQoQS/ERbp4Su9CHgmw9DqRJHuShKo4wFSzrXqU25M9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oUr+6m6t;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E4BE606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 06:28:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E4BE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oUr+6m6t
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bf3936422aso18653855e9.0
        for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 22:28:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798612119; x=1799216919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g3coiQqBFYIrOMw1AasdT3MiJ8nWiKgh4uuUdeDh1HM=;
        b=oUr+6m6tjlsEb5Nw6WT3n1U9wvyLoN//oek9QZ8MhvT0xipXx9AYC05Qcd7JTCSR3Y
         /4eFUACW2uyDB8cxhcE8fJCJyP1O9aHdqFmHUxdSQNQgE2KsbbII5LH4+FTmf+c3IV2y
         BW9FJOAEW17w64g410AReyDBn4hfps9wQMgeLd8IKSGNo1pQi3Y9oD7lqYvph6QvxNYY
         w0hEswAWHC6yTXj5Pmir1CSPHM6Y6F+qcy6xiv4ex6uOr/f36oqiEY6aZfzFTq05kpNv
         +Xv9f3zK8t+1oK3zrjUhuRxyG4KoeR+7rnVTp8iOq/8vaOj3T0/FXgA0iW3as8DTfO51
         QhvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798612119; x=1799216919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g3coiQqBFYIrOMw1AasdT3MiJ8nWiKgh4uuUdeDh1HM=;
        b=XcM6BIChbzJnnnAK1VBB6+7ELf6KGqP/9/qE4P0d7RT/WODkTfguJEbwkE5cZ0k8pv
         LLD81YldSod7OR20o+/J32fV4lzxM1HBDz55mJkolr2Waj0NYpIczkqBLYhXX4i7EptR
         +WUqSMy/RC72tbMA8sECf8roW53XWfRDTQqnbpXdgmP1AtOZ8X8CxVK5pU0agE7+e+xt
         v3Gw+10jE4r4N7vJf/4M+F4dWH8jUtEQ5pM96BUKzi39SAuWIZL3KP2T9IaowkWF1bh5
         +mqkt5AO0t5hBi62kVbD0/GRKC+IvCIDTOnbQOlUPOHCrFAotYFcY4K84sqQMdKoteFG
         3few==
X-Gm-Message-State: AB4q+uEL4iYmAq2E/+2nYorJyg1VK2HE0eCAoAvrVr3W2D4wQPaESRzc
	VWL0d6pPm+VrF3jjCsDT3/YnAU2HJDmMClxXzawsi/F54BKInA3MnHXT
X-Gm-Gg: AZFdTZcfzc5sSw4rH8wuCx9Qv7K1UzSgXJXB9l81fCRxLSd8x9wTyO2wBIT+IhPmVyb
	+bNHpgmDqBm7MXDPjby6OrllvQc0PgCbGeD9n9C+Awcblv0Y45Cr+xilGPSbZz0ch7d9xJL/P2a
	7Jo1/er40DAEKziOtDXn3NJvlgSGpckfRxhz/cCT5FGGIdgXB13sSHiUQF6Xd5CrN5L/49NvF+W
	GqLfpyKZos0UVGZ8PLvIK/69dIwBS3wx4TJ1v9B7rNFL3iEu2T2vKKotxJIgrceX+TQpsomxKt+
	F3qghys3SXbrUycfeOb37LXNeXd1iO/EXVUx92KgtNJVOfhUgR9ZnctC+EfijqHP3YnmS8bJ2ms
	UsxVZKOV7E3KDZPWRD9lxo06HRkQo/lq0EGDptioTu0hiS/USHUtzFeKWDngrjftHDchBm1/71l
	C7W/sPNWaJgdFoDcu/S7L+f6jchxIzdSwT24zgSrhxoCZEinYBb/hr+D/0ghdPa0sSLl+SQOki3
	zF1ualmxPYeDrpOpk/xXN9IRoFhJQo6k3adPiBz6RgwhQwgZYZfOdWeOyodx6JM0vG4tkF+K5oK
	jupOLlpfrhi51HoMhMdmn7Y05hbPC/Q2Oqp4wIWw7g3Do12x1yzo1NXej51kyWTIs88/1ErJk7i
	IVz7K11Aa3a1dVWbqXfa910wb
X-Received: by 2002:a05:600c:4e0b:b0:4bd:9a29:3cee with SMTP id 5b1f17b1804b1-4bdcf8f1f22mr387494255e9.34.1798612118845;
        Tue, 29 Dec 2026 22:28:38 -0800 (PST)
Received: from raspberrypi.tail8df3e9.ts.net ([5.195.128.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134463fdesm46299367f8f.18.2026.12.29.22.28.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:28:38 -0800 (PST)
From: Jizon S Arakka <asjizon@gmail.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jizon S Arakka <asjizon@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] usb: gadget: f_midi: build the interface string table on the stack
Date: Wed, 30 Dec 2026 10:28:29 +0400
Message-Id: <20261230062829.46062-1-asjizon@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222074619.175142-1-asjizon@gmail.com>
References: <20261222074619.175142-1-asjizon@gmail.com>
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

f_midi_bind() stores the per-instance configfs interface_string into the
file-global midi_string_defs[] table and passes that table to
usb_gstrings_attach(), which copies the string pointer into the gadget's
cdev->gstrings. The pointer is left in the global table after the instance
is gone, and the global table is shared by every f_midi function.

Two problems follow.

1. Stale pointer. When a MIDI function with an interface_string is removed
   (or the string is changed) and another MIDI function without one binds
   later, the second function gets the stale pointer to the freed string.
   The host reads it with the interface string descriptor:

     BUG: KASAN: slab-use-after-free in strlen+0xa0/0xa4
     Read of size 1 at addr ffff000001921e80 by task swapper/1/0
     Call trace:
      strlen+0xa0/0xa4
      usb_gadget_get_string+0xb4/0x2c4
      composite_setup+0x46c/0x6b60
      configfs_composite_setup+0xd0/0x11c
      dummy_timer+0x13d0/0x2b68

2. Shared-table race. gadget_bind_driver() drops udc_lock before calling
   the gadget driver's bind(), so two gadgets binding on separate UDCs run
   f_midi_bind() concurrently. Both write the one global table before
   usb_gstrings_attach() copies it, so a function can advertise the other
   one's string: a function with no interface_string shows a custom string,
   or a configured function shows the default.

f_midi2 already avoids this by building the string table on the stack in
its bind function. Do the same here: drop the file-global midi_string_defs,
midi_stringtab and midi_strings, and build equivalent tables as automatic
variables in f_midi_bind() from this instance's interface_string (or the
"MIDI function" default). usb_gstrings_attach() copies them, so they do not
need to outlive the call. No shared state is mutated, which closes both the
stale pointer and the race.

This supersedes the previous fix that set the global pointer on every bind;
that closed the stale-pointer case but still mutated the shared table.

This was found by code review with an AI assistant (Claude). Both symptoms
were reproduced in a QEMU arm64 guest with dummy_hcd (CONFIG_KASAN,
dummy_hcd.num=2): the KASAN splat above from the stale pointer, and the
cross-function string mix-up from two gadgets binding at once. With this
patch each function always shows its own string and KASAN stays quiet.

Fixes: 1c93738177d3 ("usb: gadget: f_midi: allow customizing the USB MIDI interface string through configfs")
Cc: stable@vger.kernel.org
Signed-off-by: Jizon S Arakka <asjizon@gmail.com>
---
v2:
 - Rebuild the string table on the stack instead of writing the global
   midi_string_defs pointer, so concurrent binds on separate UDCs no longer
   share a table (raised by an automated review of v1).
 - v1: https://lore.kernel.org/all/20261222074619.175142-1-asjizon@gmail.com/
 drivers/usb/gadget/function/f_midi.c | 37 +++++++++++-----------------
 1 file changed, 15 insertions(+), 22 deletions(-)

diff --git a/drivers/usb/gadget/function/f_midi.c b/drivers/usb/gadget/function/f_midi.c
index 48cda3439..4dbb6f9c6 100644
--- a/drivers/usb/gadget/function/f_midi.c
+++ b/drivers/usb/gadget/function/f_midi.c
@@ -210,21 +210,6 @@ static struct usb_ms_endpoint_descriptor_16 ms_in_desc = {
 
 #define STRING_FUNC_IDX			0
 
-static struct usb_string midi_string_defs[] = {
-	[STRING_FUNC_IDX].s = "MIDI function",
-	{  } /* end of list */
-};
-
-static struct usb_gadget_strings midi_stringtab = {
-	.language	= 0x0409,	/* en-us */
-	.strings	= midi_string_defs,
-};
-
-static struct usb_gadget_strings *midi_strings[] = {
-	&midi_stringtab,
-	NULL,
-};
-
 static inline struct usb_request *midi_alloc_ep_req(struct usb_ep *ep,
 						    unsigned length)
 {
@@ -878,8 +863,21 @@ static int f_midi_bind(struct usb_configuration *c, struct usb_function *f)
 	struct usb_midi_out_jack_descriptor_1 jack_out_emb_desc[MAX_PORTS];
 	struct usb_composite_dev *cdev = c->cdev;
 	struct f_midi *midi = func_to_midi(f);
+	struct f_midi_opts *opts = container_of(f->fi, struct f_midi_opts,
+						func_inst);
+	struct usb_string string_defs[] = {
+		[STRING_FUNC_IDX].s = opts->interface_string ?: "MIDI function",
+		{  } /* end of list */
+	};
+	struct usb_gadget_strings stringtab = {
+		.language	= 0x0409,	/* en-us */
+		.strings	= string_defs,
+	};
+	struct usb_gadget_strings *strings[] = {
+		&stringtab,
+		NULL,
+	};
 	struct usb_string *us;
-	struct f_midi_opts *opts;
 	int status, n, jack = 1, i = 0, endpoint_descriptor_index = 0;
 
 	midi->gadget = cdev->gadget;
@@ -887,13 +885,8 @@ static int f_midi_bind(struct usb_configuration *c, struct usb_function *f)
 	if (status < 0)
 		goto fail_register;
 
-	opts = container_of(f->fi, struct f_midi_opts, func_inst);
-	if (opts->interface_string)
-		midi_string_defs[STRING_FUNC_IDX].s = opts->interface_string;
-
 	/* maybe allocate device-global string ID */
-	us = usb_gstrings_attach(c->cdev, midi_strings,
-				 ARRAY_SIZE(midi_string_defs));
+	us = usb_gstrings_attach(c->cdev, strings, ARRAY_SIZE(string_defs));
 	if (IS_ERR(us)) {
 		status = PTR_ERR(us);
 		goto fail;
-- 
2.39.5

