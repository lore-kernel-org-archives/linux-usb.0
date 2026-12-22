Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797925588;
	b=wEnx7jYb91E96aAEPLZzmQxt2pfEYdkMnTIaG8f9kC4Kf3kGGsWYKIaaq1YgR+4w4XYQ
	 dcB9hVkClPHzeEAAcvjP9BifFYb0SsY06MAcAUjlo+bCFfCT0G4AkES/2SZ6QIjBoyk2F
	 OdzaYVWeZ2VL9zVmHXMK+aKQt7Vh/3lkjgJzlBAEtf3MmErZ2a3MYqh3rH/s4GHsFzabR
	 EWtS2xLPs6gIkQfOEVrXeSvjFSylm6h0QHTtENrRrDFNVPfB7vvrVH4rwc7sVDEfxOY7R
	 hS8736k1c5f/zDqZXjTzJXpMhR1Fn2rl/bfD8VikqH51c6ZeOGr8xgNHxySXmV72AZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797925588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kdnVgn+ZAhpPzmjry/IMfsZPsVNkGa5FPGsGYhCw/LU=;
	b=SRlJZhKQGgRbcQpSOk904/mtA5oB/l2f1RxYVnVaDV0j9KUQkdkkznH406M9zSjT8oCp
	 A63I0HKyqcRwPb8HC5FQyx8UnJMwT5LbAxqDfw5jeYFNCfiit1Ba1Wv+kjP1+3DBtd69c
	 SO8mjnd43m5HFzW8ik3/b+TlsUdnWKW6gDRUPiq5CJn1rxvEJZNVRatpVJwEMV60ClxbW
	 2hCnW8DTDIcqLO5dS9w5XlXAEinQTbLcVZLdQvoUpXgoc5IB5pq15b4yNJOAptUwWUD4y
	 xez5C2qEEPVfVoEnrhFLm5pXzrJsbPCcgB1sezHsDffzXi6Nn6rdGROvcxTB0bmjW1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FdLVJDx0;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 703C7606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 07:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 703C7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FdLVJDx0
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so6069705e9.1
        for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 23:46:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797925587; x=1798530387; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kdnVgn+ZAhpPzmjry/IMfsZPsVNkGa5FPGsGYhCw/LU=;
        b=FdLVJDx0ihsnUYKQi39X0BxzIvo0u98AEo1hEqqauZy7giK8HB68Y6dFnqryYgfOfT
         OiWqoZhgGTaalGRe4y+uTJF0DDOQrwNJgNOJQyAA59C7TA7HIHnCj5qGmiEvhIgaFPGr
         Ux95o52QHL2848Q50xF2hpPByIV5ZiDHmB7iiT3YnV6i29LNn944WQwrSkOhO7k9x2yq
         6CcdEriEGf6BOu/1lkYFlrL+FV8NxWOJWX0kDdD4uafcBI/yejuW5FCiE2smKNKbSF9H
         9yCih61/aBGF4NKrn1lNlk7FTlsCphDznZy2w4tXk4v07rI1lTTPloPy//DUQXIa5J04
         e2gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797925587; x=1798530387;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kdnVgn+ZAhpPzmjry/IMfsZPsVNkGa5FPGsGYhCw/LU=;
        b=JkARUjGmGVJhxruLoQCQBuLRrBsZBFeDK0JIHQUlEEGbJzzFC1OHuxRRYQ1U0jq5sq
         zDgdYmbHFmxBItIA5M3mBXAdDRlXo9u5mCfRy+MYiZfj3YDuAMVDjY7Pnw25iwanWl9M
         TjELb5umX4Juus1a8n9eKtuTGu73G3bmwTZxA+Re/TtaoVv3kUmPGeVUPuF1PmnOWdoa
         awYOLDUlWQkQHDTCUysJeK5yDL+gp1HF7TdVWNAG6KSxtehK8v5E6c0O05iii+4gdYlU
         uHLiBHy3zy57rG/SRVnraK1jp0lJiAPNfxqKfxaGhhTfIS9Vj6k/ud2/zBLxlMdmPSlA
         NOSA==
X-Forwarded-Encrypted: i=1; AL+hErHUGf0rrwCBueNorIVc7gwXJDgJZ1l3OZavnnU3gTskEdpczprdu9v2k2TNDGaBQulHTfcC7TzrD60=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUox2qKA+XWDwUtt16hIsiZPqdZVtELBgRx8OPT2QeleIqR/ey
	9FkutSduh5MqT4+iuL4/GFtmDGaJ8taNoVi5Zd+ZnNZar8sCMLuEsqoI
X-Gm-Gg: AZFdTZdG+TnuMHdI6dXnsGxJa78g/mfar6L8VRIDqJfxGY+ReqdEOZvlXZSXvd+B9+R
	lzn/YBi7GR6tgQpFH/hoc+T/tdx/10MF7nf/0doroItW8sZQYWdTiqFx/3Q856Z+QsS5G35tXfl
	FI97osN4TirHTUZmEUZAq3cJZ9woWGZrP+F4GsQyiruU/edAXiJ4j2296rAbhyKxFDvcjqN5XZk
	tXPOH7yrCdaT8ShWYp6ZpTKtSEEvyx+9T3fWNogi80wNsXial9YTQCVFJsXelI8NBHMUhrMi05H
	kSb3ClBOOzMvCK+L0VAzCyeOy3yp8q45ulsAaxIc77UZVn+SfZRh+BiNjnf3YdxkG0Qxm1+3hyQ
	2etoBmZrt0ti3RQYnR2L7PaAm8OsBK/rumIXlu7kRV2F5GqRZ4oQMs7h4b38BkEgcV/+xTGzyRK
	ryEiDL3ZM+vA1KJRgX1KInb7+LPQXvSX8fHc3NsXP/binIsZeq8T+k7jDKttQpgQPXVdDU/AW+F
	jYgIn4SZlCsZrgtwuZ1vTht3Xf+G3k0vdg/7AaZo+nc/RGXrgRKf0U4/hhMCGEj/lQRTRYLzUAI
	QsM9eQRimxmorvaKanasJWP+HEliTgGkJuvJWUl3OLIFwL6ydY3KjOS3pVlF1QEwXu1TXfuzLOt
	8ZefGcvHYPmDHqbaxIMUx+fK6oW8=
X-Received: by 2002:a05:600c:4690:b0:4bd:bae4:b9cc with SMTP id 5b1f17b1804b1-4bdcf8ab6c0mr21383225e9.13.1797925586813;
        Mon, 21 Dec 2026 23:46:26 -0800 (PST)
Received: from raspberrypi.tail8df3e9.ts.net ([5.195.128.145])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm217174045e9.15.2026.12.21.23.46.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 23:46:26 -0800 (PST)
From: Jizon S Arakka <asjizon@gmail.com>
To: asjizon@gmail.com,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neill Kapron <nkapron@google.com>,
	Victor Krawiec <victor.krawiec@arturia.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] usb: gadget: f_midi: always set the interface string before binding
Date: Tue, 22 Dec 2026 11:46:19 +0400
Message-Id: <20261222074619.175142-1-asjizon@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <N>
References: <N>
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

f_midi_bind() stores the configfs interface_string of the instance in
the global midi_string_defs table only when one is set, and
usb_gstrings_attach() copies that pointer for the gadget. The pointer
then stays in the global table after the instance is gone.

When a MIDI function with an interface_string is removed (or its
interface_string is changed) and another MIDI function without one is
bound later, the second function gets the stale pointer to the freed
string. The host reads it with the interface string descriptor:

  BUG: KASAN: slab-use-after-free in strlen+0xa0/0xa4
  Read of size 1 at addr ffff000001921e80 by task swapper/1/0
  Call trace:
   strlen+0xa0/0xa4
   usb_gadget_get_string+0xb4/0x2c4
   composite_setup+0x46c/0x6b60
   configfs_composite_setup+0xd0/0x11c
   dummy_timer+0x13d0/0x2b68

Even when the first instance still exists, the second function shows
the interface string of the first one instead of the default.

Set the string on every bind, using the default "MIDI function" when no
interface_string is configured.

This was found by code review with an AI assistant (Claude). The KASAN
report above is from a QEMU arm64 guest with dummy_hcd: bind a MIDI
function with an interface_string, unbind and remove it, then bind a
second MIDI function without one. With this patch KASAN stays quiet and
the host reads "MIDI function" for the second function.

Fixes: 1c93738177d3 ("usb: gadget: f_midi: allow customizing the USB MIDI interface string through configfs")
Cc: stable@vger.kernel.org
Signed-off-by: Jizon S Arakka <asjizon@gmail.com>
---
 drivers/usb/gadget/function/f_midi.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/gadget/function/f_midi.c b/drivers/usb/gadget/function/f_midi.c
index 48cda3439..a24a0a88f 100644
--- a/drivers/usb/gadget/function/f_midi.c
+++ b/drivers/usb/gadget/function/f_midi.c
@@ -888,8 +888,8 @@ static int f_midi_bind(struct usb_configuration *c, struct usb_function *f)
 		goto fail_register;
 
 	opts = container_of(f->fi, struct f_midi_opts, func_inst);
-	if (opts->interface_string)
-		midi_string_defs[STRING_FUNC_IDX].s = opts->interface_string;
+	midi_string_defs[STRING_FUNC_IDX].s = opts->interface_string ?:
+					      "MIDI function";
 
 	/* maybe allocate device-global string ID */
 	us = usb_gstrings_attach(c->cdev, midi_strings,
-- 
2.39.5

