Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798375566;
	b=13ZOOol4SIn0052szCTxfV2hc5wJ80iMa+Dh7wulnedVqnZ6D4YRHWXQCiJG1UtdMlev
	 nhZA6G0MawZyZ/mboSExn2cm9DKNUHgsw62BAhRt41ZZCHEh/H9vJgv0eWTnHzyLnZlHE
	 xhvwsWEUQHdeZxJmV8w/227HPJWWyz1rmcaIDD3nBELc2t/sGkRFWvpFbtDppIXb1cIXX
	 r6lKPYi6myDN5YKnz9GZN0+eoC4zYWwtmARX+cIR2SfF5LmXlCY3bBQe4Osujpg/Pj5EN
	 hKfqf7OHNq3TYcfvBtkOrINf6l1pAX1/Wj7vqwwmQk2WxO+Mx20Up6/B/n3Mneb4FZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798375566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=iaSpZ7TE0kQwtNzFGdQ8LVCzuPE+hl+M8etR3mXGxZI=;
	b=PNm9iGE6UAmF/vHM13Yuk8YNt7tTxYEeHyP1JEbl785NgiIigHnXRduKe28ZynCKFGEx
	 rfZtAjqDcaJT5vlLrJRLWr1Tj+u+oBQtlYOa6EfQdMO/w6xJzdL5F6vv8vzGKpXVkhHYB
	 nzrenZG7AXJBVkENnFA0Avz5DvSZ+cN75k8ogh9lNNwnybKxO8Qor8rlCpw7U+vi+1pGQ
	 Q1Q5BpNjDXZplRH4NTRwNTxhnqgdO0zPuyVmzqqQOoxYC71T7/4/SnVcpxB7LDhwKXC3M
	 kc7/UgNpvB1OUA5ICBLfngNOLi7beXkg/C3rgXkvI5DVVBjDmr8WPzpDCgLRcA7gVTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HRhTSvdw;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C43F2606A31A
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 12:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C43F2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HRhTSvdw
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso2415564a12.0
        for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 04:46:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798375565; x=1798980365; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iaSpZ7TE0kQwtNzFGdQ8LVCzuPE+hl+M8etR3mXGxZI=;
        b=HRhTSvdwuVecQlO5DM656BcISm5XQVXhEnXlHd4zmhWgX/YvsGX2IlUelhlvHjUrhF
         97hUwiNjddOCov7xQvNZdOPPknmGUFJTiI3pLITb4CXiIcq/v/6ZGa/TdfDV6smMQ/Kn
         bLo7JuSXQVX6497IrC7b3+5ob3x488FuhGBqmX10krhoOmgtKvTbzhAKCParCWRZXqqt
         oasClNn4IbbmfULxmGaBpxQRPNvJoDEQzzpWZFr9BVquqYMSTA+tI2xkFaxqPtDh1Eu4
         a0g+D12rMef/3EAq0i3UYloUYw9uAZWJnkYy7Eh1pSverFzwrTtQbfwC0AYx1EVDmjCb
         KCSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798375565; x=1798980365;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iaSpZ7TE0kQwtNzFGdQ8LVCzuPE+hl+M8etR3mXGxZI=;
        b=ZvLTdgIKPMRXqSlPtliWvYpCfbNGSEZ/3i9lyNpbHrcw0FZ5X2oDSzCC6Kfyt6R9gC
         zilKsdLeeqChMede46BnYUBhPobG8X2Q2MSX+9LkWOnZ0yJaESNUPcVNlGrrSLMy8UEJ
         4egmwOOjcNdRfARMXWSlwEqCqKdQhUMgCk0yLCXA7i+1R4mikbsZiQLHdsMw6m9MTh3d
         meLSY9GQqhKgGfQDiuj5JnlSUziCaoXuLHKAqxJ3+rv2SI5a/Zg0Qx4rJrSXIoMP1c5O
         vTxZuAFDglXPO2uW+wpiiSAzAg6ykFk22Gf204q4ncRbCiCfquWPO6KYzpS65/nn4uIL
         Fexg==
X-Gm-Message-State: AB4q+uHkgyx15lAw9kPenVrBjpnLxetJoQPi22FhfZu60cZaKrcSBbS9
	SF5TlDuaqNFZOf+znxolfTdDmznXYGisjEPxmY1dhZDXbxHOHF8e1D13
X-Gm-Gg: AZFdTZc87cf/0BoMrV8swO1vxrwMSkjOm6WmVh9JkV9e1LfrBNyqhTb3GzRisw3n6t1
	ugnwwNaOVo3XlO+uD5MaTDZWM4J//VSAewSCBN+vQNnEexq2XpYxvzxYPXyIuX5YIgvlA/mtzCZ
	Qthyk+2gEXgWvgsjP78NzUGAB9DAZdoEVHcfNgpq4xGuv9IXyN6OUAYN7CHCHCNhrOFR/aGwCgT
	5Y2GZsXAbwMYMr4awloP1boM34xIDuDEulbX6sGDzgTyOm+Coud6bcvE8KONcqpJ6iqdUmbIMnY
	0tBMWpfuRPbp5fQ3G9ZJdCUW4a5Sv/PGlL1VY/Ad2gEI3NG3fsKLiTW9EDe/U+TtCDMgrtaB6H4
	nxYND7dxpgIqh09QaRKF4oJ7B4tndnEDWxDtprzP+jTc9jj+SB/8CIkO0QnEkJ/qvd7hTLc3uO4
	WcyiInI9N6eaWKgxxqMFnyieSaApBWK9VSDomvmuR/xwJuGMwEldyKiWNimbPbV2n2RNV7tpouf
	E5ramnEm9zr/Hd7Fqvs7Xz8xx90SzdPFPFeUfMmLjHmk2sv2KQA2n3M4/p31CXmglJb0o+KPciP
	ca88c1hkMubQmAe2lZ/y1NkbXJlxjyhO3YQE74BlikDRmmMSuS1onDk2xNU8MU8NGZ8TJq+ogIF
	xdQw8Yuj2uOmMkVItWNXmMHPZ/67t5pHyaZHiQh9QrPnf25dZh5mYS4IyLC+2i8zVUA==
X-Received: by 2002:a05:6a20:7f8f:b0:41c:35da:cd4 with SMTP id adf61e73a8af0-430dda1962bmr14917390637.60.1798375564961;
        Sun, 27 Dec 2026 04:46:04 -0800 (PST)
Received: from fedora ([187.120.159.107])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm74642218c88.7.2026.12.27.04.46.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:46:04 -0800 (PST)
From: Guilherme Giacomo Simoes <trintaeoitogc@gmail.com>
To: nkapron@google.com,
	gregkh@linuxfoundation.org,
	tiwai@suse.de,
	trintaeoitogc@gmail.com,
	joshua.crofts1@gmail.com,
	skunkolee@gmail.com,
	aichao@kylinos.cn,
	nogikh@google.com,
	x-professor@outlook.com
Cc: linux-usb@vger.kernel.org
Subject: [PATCH] usb: gadget: f_midi2: add state flag to avoid use-after-free races
Date: Sun, 27 Dec 2026 09:45:52 -0300
Message-ID: <20261227124552.21337-1-trintaeoitogc@gmail.com>
X-Mailer: git-send-email 2.54.0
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

f_midi2 has no state indicating that it is in a transition (such as
unbind or set/change mode), which leads to multiple possible
use-after-free bugs.

Add a state indicator to struct f_midi2. Set it to the temporary state
during unbind, disable and set/change mode, and check it in the
functions that can hit a use-after-free due to a race, so they know
whether the function is active.

Fixes: 8b645922b223 ("usb: gadget: Add support for USB MIDI 2.0 function driver")
Signed-off-by: Guilherme Giacomo Simoes <trintaeoitogc@gmail.com>
---
 drivers/usb/gadget/function/f_midi2.c | 83 +++++++++++++++++++++++----
 1 file changed, 73 insertions(+), 10 deletions(-)

diff --git a/drivers/usb/gadget/function/f_midi2.c b/drivers/usb/gadget/function/f_midi2.c
index 295f8cb5c012..b53ccaf57323 100644
--- a/drivers/usb/gadget/function/f_midi2.c
+++ b/drivers/usb/gadget/function/f_midi2.c
@@ -3,8 +3,10 @@
  * f_midi2.c -- USB MIDI 2.0 class function driver
  */
 
+#include <linux/atomic.h>
 #include <linux/device.h>
 #include <linux/kernel.h>
+#include <linux/processor.h>
 #include <linux/module.h>
 #include <linux/slab.h>
 
@@ -111,6 +113,16 @@ enum {
 	MIDI_OP_MODE_MIDI2,	/* MIDI 2.0 (altset 1) is used */
 };
 
+/* Function lifecycle state used to synchronize ALSA triggers with teardown */
+enum f_midi2_state {
+	F_MIDI2_STATE_UNSET,		/* not configured */
+	F_MIDI2_STATE_ACTIVE,		/* idle, operations may start */
+	F_MIDI2_STATE_SET_ALT,		/* set_alt() in progress */
+	F_MIDI2_STATE_DISABLE,		/* disable() in progress */
+	F_MIDI2_STATE_UNBIND,		/* unbind() in progress */
+	F_MIDI2_STATE_TRANSMIT,		/* transmit callback in progress */
+};
+
 /* Resources for MIDI 2.0 Device */
 struct f_midi2 {
 	struct usb_function func;
@@ -135,6 +147,7 @@ struct f_midi2 {
 
 	int midi_if;			/* USB MIDI interface number */
 	int operation_mode;		/* current operation mode */
+	enum f_midi2_state state;	/* function lifecycle state */
 
 	spinlock_t queue_lock;
 
@@ -150,6 +163,31 @@ struct f_midi2 {
 
 #define func_to_midi2(f)	container_of(f, struct f_midi2, func)
 
+static void f_midi2_release_busy_state(struct f_midi2 *midi2,
+				       enum f_midi2_state old_state)
+{
+	enum f_midi2_state old = old_state;
+
+	WARN_ON_ONCE(!try_cmpxchg(&midi2->state, &old,
+				  F_MIDI2_STATE_ACTIVE));
+}
+
+static bool f_midi2_claim_state(struct f_midi2 *midi2, enum f_midi2_state new_state)
+{
+	if (midi2->state == F_MIDI2_STATE_TRANSMIT)
+		if (midi2->state == new_state)
+			return false;
+
+	for (;;) {
+		enum f_midi2_state old = F_MIDI2_STATE_ACTIVE;
+
+		if (try_cmpxchg(&midi2->state, &old, new_state))
+			return true;
+
+		cpu_relax();
+	}
+}
+
 /* convert from MIDI protocol number (1 or 2) to SNDRV_UMP_EP_INFO_PROTO_* */
 #define to_ump_protocol(v)	(((v) & 3) << 8)
 
@@ -747,9 +785,12 @@ static void process_ump_transmit(struct f_midi2_ep *ep)
 	struct usb_request *req;
 	int len;
 
-	if (!usb_ep->usb_ep->enabled)
+	if (!f_midi2_claim_state(midi2, F_MIDI2_STATE_TRANSMIT))
 		return;
 
+	if (!usb_ep->usb_ep->enabled)
+		goto fail;
+
 	for (;;) {
 		req = get_empty_request(usb_ep);
 		if (!req)
@@ -765,6 +806,9 @@ static void process_ump_transmit(struct f_midi2_ep *ep)
 		if (queue_request_ep_in(req) < 0)
 			break;
 	}
+
+fail:
+	f_midi2_release_busy_state(midi2, F_MIDI2_STATE_TRANSMIT);
 }
 
 /* Complete handler for UMP EP-in requests */
@@ -1015,9 +1059,12 @@ static void process_midi1_transmit(struct f_midi2 *midi2)
 	int len, size;
 	u32 ump;
 
-	if (!usb_ep->usb_ep || !usb_ep->usb_ep->enabled)
+	if (!f_midi2_claim_state(midi2, F_MIDI2_STATE_TRANSMIT))
 		return;
 
+	if (!usb_ep->usb_ep || !usb_ep->usb_ep->enabled)
+		goto fail;
+
 	for (;;) {
 		if (!req) {
 			req = get_empty_request(usb_ep);
@@ -1050,6 +1097,9 @@ static void process_midi1_transmit(struct f_midi2 *midi2)
 		else
 			put_empty_request(req);
 	}
+
+fail:
+	f_midi2_release_busy_state(midi2, F_MIDI2_STATE_TRANSMIT);
 }
 
 /* complete handler for MIDI1 EP-in requests */
@@ -1314,6 +1364,9 @@ static int f_midi2_set_alt(struct usb_function *fn, unsigned int intf,
 	if (midi2->operation_mode == op_mode)
 		return 0;
 
+	if (!f_midi2_claim_state(midi2, F_MIDI2_STATE_SET_ALT))
+		return -EBUSY;
+
 	midi2->operation_mode = op_mode;
 
 	if (op_mode != MIDI_OP_MODE_MIDI1)
@@ -1327,20 +1380,19 @@ static int f_midi2_set_alt(struct usb_function *fn, unsigned int intf,
 	}
 
 	if (op_mode == MIDI_OP_MODE_MIDI1)
-		return f_midi2_start_eps(&midi2->midi1_ep_in,
-					 &midi2->midi1_ep_out, fn);
-
-	if (op_mode == MIDI_OP_MODE_MIDI2) {
+		err = f_midi2_start_eps(&midi2->midi1_ep_in,
+					&midi2->midi1_ep_out, fn);
+	else
 		for (i = 0; i < midi2->num_eps; i++) {
 			ep = &midi2->midi2_eps[i];
 
 			err = f_midi2_start_eps(&ep->ep_in, &ep->ep_out, fn);
 			if (err)
-				return err;
+				break;
 		}
-	}
 
-	return 0;
+	f_midi2_release_busy_state(midi2, F_MIDI2_STATE_SET_ALT);
+	return err;
 }
 
 /* gadget function get_alt callback */
@@ -1467,12 +1519,17 @@ static void f_midi2_disable(struct usb_function *fn)
 
 	midi2->operation_mode = MIDI_OP_MODE_UNSET;
 
+	if (!f_midi2_claim_state(midi2, F_MIDI2_STATE_DISABLE))
+		return;
+
 	f_midi2_usb_ep_disable(&midi2->midi1_ep_in);
 	f_midi2_usb_ep_disable(&midi2->midi1_ep_out);
 	for (i = 0; i < midi2->num_eps; i++) {
 		f_midi2_usb_ep_disable(&midi2->midi2_eps[i].ep_in);
 		f_midi2_usb_ep_disable(&midi2->midi2_eps[i].ep_out);
 	}
+
+	f_midi2_release_busy_state(midi2, F_MIDI2_STATE_DISABLE);
 }
 
 /*
@@ -1982,7 +2039,8 @@ static int f_midi2_bind(struct usb_configuration *c, struct usb_function *f)
 
 	midi2->gadget = cdev->gadget;
 	midi2->operation_mode = MIDI_OP_MODE_UNSET;
-
+	/* until this moment, midi2 don't have any state */
+	WRITE_ONCE(midi2->state, F_MIDI2_STATE_UNSET);
 	status = f_midi2_create_card(midi2);
 	if (status < 0)
 		goto fail_register;
@@ -2078,6 +2136,7 @@ static int f_midi2_bind(struct usb_configuration *c, struct usb_function *f)
 	}
 	f_midi2_free_usb_configs(&config);
 
+	f_midi2_release_busy_state(midi2, F_MIDI2_STATE_UNSET);
 	mutex_unlock(&f_midi2_desc_mutex);
 	return 0;
 
@@ -2098,6 +2157,9 @@ static void f_midi2_unbind(struct usb_configuration *c, struct usb_function *f)
 	struct f_midi2 *midi2 = func_to_midi2(f);
 	int i;
 
+	if (!f_midi2_claim_state(midi2, F_MIDI2_STATE_UNBIND))
+		return;
+
 	f_midi2_free_card(midi2);
 
 	f_midi2_free_ep(&midi2->midi1_ep_in);
@@ -2108,6 +2170,7 @@ static void f_midi2_unbind(struct usb_configuration *c, struct usb_function *f)
 	}
 
 	usb_free_all_descriptors(f);
+	f_midi2_release_busy_state(midi2, F_MIDI2_STATE_UNBIND);
 }
 
 /*
-- 
2.54.0

