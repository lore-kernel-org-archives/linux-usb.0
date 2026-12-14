Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274299;
	b=oC+Tw+Y/R8uKG7/zQG8fLZI2c7oSUhLTEHUOidQgrnafklvoPJAAnvDMsJirm6fVOOoV
	 889fuIKIjEsLiq7GQl19DlWm6oRJhwiidxt8DTFf6rJOQpn9PQoCc6Ro5RobnMROvw5YD
	 WshPzg1lXm+JbEl4P2OkWeL4IxYzwbgRYfVNtWKnRYVL4Itir3NstxMutHoSkmjf46aCm
	 LH5zJ7+Q1YmsrFkLHCWSEMjZLp60EqJzAUw2rP1jrarDeDLwHf4icCJAcqT9ARvX7q4q/
	 dbKNzw9Q8W3+KzKeNQ+8sT4HjqW61pwIbPUJQnOdQTdGonKUDKRvfJ6/FmH4wNzKK6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=LFlGYTjkzmEVY95ZFJqD9J3CYtzDygsDzEjawRYMDqg=;
	b=WSXc5naE5hvHjwH6T8V7pDFzIAT8h6bNcU5XcDFh6sWal6Iz03NKH/roMoDgz+3yWtP0
	 3tJBYBWyeIIMU9Aneo33sp7kcxEd37yxuJcYoSFub5HKeHT3WaNAbt3i8TeOTqGh83Z35
	 K0oOtSYaTqWhNO7FIpJNPtreie14lL0cNXa7dDhwEkfVlQxV/YiT6USLa9/0DEPe0Wr4A
	 eTsyRZBHhoNUu1DIKSKo1xyX9VIvxLz1tzMH8JxjLW9yHMyPllfVxPyg7cM9I8dcNkQh/
	 Xpv605LUAh1x4jm9T0QdJ3ZoDzioshrZInXG7Qfhh4+X88ugpR3yhgr7FWc9sFNtE/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PpCXvgVh;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA39B606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 18:51:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA39B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PpCXvgVh
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-92123f02faeso36294276d6.1
        for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 10:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797274298; x=1797879098; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LFlGYTjkzmEVY95ZFJqD9J3CYtzDygsDzEjawRYMDqg=;
        b=PpCXvgVh0pCxsfrTFgG3eC3hKJKmP0MpJCbGpSXKTm60Jt8TkpDFJs63QV47iH6oMq
         BLJkP2tIerCwqAlkzSilB2A3lrku2YzdX3H/lW/bpIYxegq1ElzC3pu5KHvysY/hsi/a
         xqP0ydbB93knyfNBBTSLgHws7KTC8/LCE173XEexhTEsqDHGpaAdKg/zC7ZT7kd4aYZh
         WH8sSzQ9ZYceODV/vZ02y2Rac4iryJQs0rb+D0JOWbY4knR2czzUNaCAW28cDIv5wBzq
         cWPRT0egmwNhYFTe9i3qAxibq4nVO1aqepyPhj0yW4v4x7/t+Ti9VKkV+Rl7hYQ+MamF
         wD9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274298; x=1797879098;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LFlGYTjkzmEVY95ZFJqD9J3CYtzDygsDzEjawRYMDqg=;
        b=kf/O/3z2R8DHAN3fOnkz0BlZptZF2LuExaKxau1NqI0IX+qK/OeqbHhwBAlujR2sps
         b04JKnqDZBbfazSdqj79TCs2iDKRDBpeM+dhFReCeTg0MfSqmAKBBnfCJDf2/xxCadV0
         rU13kFwvcSuRLn4ocdRUAJsYwD44JokQ2GsmmfVT3wNk6Ddn9TVAVLRFIV3u2w7HR3Zi
         iWFO/2fHRVOsiY/oKQmjNwwcFfXplZovPcQ5wViD5OwgV1ixHKvU3hdeYgV728bhn1ku
         PhUBqyd14LylMlz9GK5LQGM8egYNRC0VJiVfxLB4U4GwB34TTz77DOa6fUoGuLKO0Y5m
         kV3w==
X-Gm-Message-State: AB4q+uHceoqwjSK7vKqlSj5WXmMwRojQw+F77LHLBG0qARJo63Oa7fzx
	I9NEYxZC85EzOaIUakZemZRj0yo65MEC4smJlzFvABTGh6PZoyy1wSU2
X-Gm-Gg: AZFdTZdYVQvta/+C1HLRGhkbJBD3lBu5cYhUbQFSWpDYTlXx+daOiAEERUnhNMU/196
	mk/RMCtWNLNKs/mMYjdCcZoPc3ylVG3eIVwJWglLnEjKpB0gZuwA9UMZ+7Tq+1oss48qx0E7t6M
	rgEe6PUyz2SADzdsm7GCVyQFvHU5QdE4J4cx7nGrI6qG08fE5gYd+h1dwYTurom8ZWkewDsaSjE
	zJgI4lHgoCDFV/81sdJH7aS2kWRKxWCvFY7ssXPwGvL83XCxbc/dE4jxSTKY8UM6BSv1I9tUA0r
	sP8quAu1943ehpizluNT4iKQTfwnqXInjTX5/dFFS9dDahqvPIwprjm2L3Y2zwNVdIERRRcn0Ys
	tdm/VUjW0MA5zAj11TnYRrblG9eB9QyHpyWmSLlh7ZwBi3tYDooa2OBWE/xVZ1CqLkYlmyfXpoi
	QTadtJkSJ5Q35PHhB7XuuB5+8j3HgEfl5un1HmeXFuu8oZtDShM2RuN+chAHBADXvtcwWNcT5dn
	CfIEaIWvpH/OtCgcgDOvTXujHWbgiT0f1W9zqwI9yUzRMoTO/z4XV1edTpzITw5GGZxO50YEQ/L
	klHudeF5XXsFr38hoq3CWR0h1WDXUzW2TIG01N1i8NglwsB9x2m/GzGH+DOhCZxybKpC5/YnqnF
	eWmDL4kt/3xwe
X-Received: by 2002:a05:6214:4882:b0:923:b679:718c with SMTP id 6a1803df08f44-923fc110ed1mr132375366d6.26.1797274297490;
        Mon, 14 Dec 2026 10:51:37 -0800 (PST)
Received: from localhost.localdomain ([2601:197:80:4a36:74c4:4f9d:76ae:108b])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9240795af58sm41755226d6.2.2026.12.14.10.51.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 10:51:37 -0800 (PST)
From: Bryan DiMaio <bryan.dimaio@gmail.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bryan DiMaio <bryan.dimaio@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] usb: dwc2: gadget: fix isochronous target frame check at frame number wrap
Date: Mon, 14 Dec 2026 13:51:19 -0500
Message-ID: <20261214185119.58929-1-bryan.dimaio@gmail.com>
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

dwc2_gadget_target_frame_elapsed() decides whether an isochronous
request's target (micro)frame has passed using hs_ep->frame_overrun,
which dwc2_gadget_incr_frame_num() sets only on the one increment that
wraps target_frame past DSTS_SOFFN_LIMIT. The next increment clears it
again.

When requests are queued ahead of the bus, target_frame wraps before
the bus frame number does. With bInterval 1 at high speed and the bus
at, say, 0x3ffe, the target goes 0x3fff, then 0 (frame_overrun set),
then 1 (frame_overrun cleared). For target 1 the check becomes
"current_frame >= target_frame", 0x3ffe >= 1, so the request is taken
as elapsed and given back with -ENODATA although its frame is still
ahead. The same happens to every target until the bus frame number
wraps too.

Compare modulo the frame number range instead: the target has elapsed
when the current frame is at it or less than half the range past it,
which is what the frame_overrun branch already meant. frame_overrun
then has no reader, so remove it.

Seen with the UAC2 function on a Raspberry Pi 5 (BCM2712, dwc2 in
buffer DMA mode) running high-bandwidth isochronous endpoints (two
624-byte transactions per microframe: 32 channels at 88.2 and 96 kHz).
A trace of u_audio's completions showed one pair of -ENODATA givebacks
on the OUT endpoint and, within 6 us, one on the IN endpoint, at the
first frame number wrap after each stream start, at the same two target
frames every time; the next pairs came at multiples of 2.048 s (the
microframe number's period). In a USB audio round trip this is an
8-sample step at 96 kHz during the first seconds of every stream.

With this change, on the same hardware (Raspberry Pi kernel 6.18.34,
where this function and dwc2_gadget_incr_frame_num() are identical to
mainline), 40 stream starts each at 96 and 88.2 kHz read one round-trip
level throughout every start, where the unpatched kernel stepped on
most of them. A userspace model of both versions of the function, fed
targets ahead of and behind the bus across a wrap, shows the old one
misjudging targets one ahead of a wrapped bus and the new one none,
with identical results away from the wrap.

The bug was located, and this change written, with the help of an AI
coding assistant (Anthropic's Claude), working from traces and
measurements taken on the hardware above; the submitter reviewed and
tested it.

Fixes: 381fc8f82289 ("usb: dwc2: gadget: Add Incomplete ISO IN/OUT Interrupt handlers")
Cc: stable@vger.kernel.org
Signed-off-by: Bryan DiMaio <bryan.dimaio@gmail.com>
---
 drivers/usb/dwc2/core.h   |  2 --
 drivers/usb/dwc2/gadget.c | 24 ++++++++++--------------
 2 files changed, 10 insertions(+), 16 deletions(-)

diff --git a/drivers/usb/dwc2/core.h b/drivers/usb/dwc2/core.h
index 54c040da0..859311553 100644
--- a/drivers/usb/dwc2/core.h
+++ b/drivers/usb/dwc2/core.h
@@ -106,7 +106,6 @@ struct dwc2_hsotg_req;
  * @last_load: The offset of data for the last start of request.
  * @size_loaded: The last loaded size for DxEPTSIZE for periodic IN
  * @target_frame: Targeted frame num to setup next ISOC transfer
- * @frame_overrun: Indicates SOF number overrun in DSTS
  *
  * This is the driver's state for each registered endpoint, allowing it
  * to keep track of transactions that need doing. Each endpoint has a
@@ -147,7 +146,6 @@ struct dwc2_hsotg_ep {
 	unsigned int            wedged:1;
 	unsigned int            target_frame;
 #define TARGET_FRAME_INITIAL   0xFFFFFFFF
-	bool			frame_overrun;
 
 	dma_addr_t		desc_list_dma;
 	struct dwc2_dma_desc	*desc_list;
diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index adc3df0ca..de7d604d0 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -110,7 +110,7 @@ static inline bool using_desc_dma(struct dwc2_hsotg *hsotg)
  * @hs_ep: The endpoint
  *
  * This function will also check if the frame number overruns DSTS_SOFFN_LIMIT.
- * If an overrun occurs it will wrap the value and set the frame_overrun flag.
+ * If an overrun occurs it will wrap the value.
  */
 static inline void dwc2_gadget_incr_frame_num(struct dwc2_hsotg_ep *hs_ep)
 {
@@ -121,12 +121,8 @@ static inline void dwc2_gadget_incr_frame_num(struct dwc2_hsotg_ep *hs_ep)
 		limit >>= 3;
 
 	hs_ep->target_frame += hs_ep->interval;
-	if (hs_ep->target_frame > limit) {
-		hs_ep->frame_overrun = true;
+	if (hs_ep->target_frame > limit)
 		hs_ep->target_frame &= limit;
-	} else {
-		hs_ep->frame_overrun = false;
-	}
 }
 
 /**
@@ -1348,20 +1344,20 @@ static bool dwc2_gadget_target_frame_elapsed(struct dwc2_hsotg_ep *hs_ep)
 	struct dwc2_hsotg *hsotg = hs_ep->parent;
 	u32 target_frame = hs_ep->target_frame;
 	u32 current_frame = hsotg->frame_number;
-	bool frame_overrun = hs_ep->frame_overrun;
 	u16 limit = DSTS_SOFFN_LIMIT;
 
 	if (hsotg->gadget.speed != USB_SPEED_HIGH)
 		limit >>= 3;
 
-	if (!frame_overrun && current_frame >= target_frame)
-		return true;
-
-	if (frame_overrun && current_frame >= target_frame &&
-	    ((current_frame - target_frame) < limit / 2))
-		return true;
+	if (target_frame == TARGET_FRAME_INITIAL)
+		return false;
 
-	return false;
+	/*
+	 * Frame numbers wrap at limit, so compare modulo the frame number
+	 * range: the target has elapsed when the current frame is at it or
+	 * less than half the range past it.
+	 */
+	return ((current_frame - target_frame) & limit) < (limit + 1) / 2;
 }
 
 /*
-- 
2.54.0 (Apple Git-157)

