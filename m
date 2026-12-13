Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159263;
	b=edkqG9Vt0IpUqBdBJMMd/NUXnvM5ZrWqOIqMm9VrTjgImT/yxNK/gYaQ2tteITrv3dXJ
	 FdEVi602XZGUFbBXuUDAjAhydJUe1zys1VQlSF64I2I0+TLKfabp+dCebWU3Rveu9XRjc
	 EAQGf7tiM2Hpc8Ra2WyVFzYY4D/D1NjyxLCzzt6Jw63sYf+2BgzDJ2KPOGS5RTjvmsjr+
	 fIXPIhqTgbwlai41c+xrR+lWT/o906J9b8rG6pOezT146CMVM2Dj59K0gAtExsNzJ78rc
	 Is5CkO3RSo09ZGFFVqMXvsOgE2ur5pbuaQYmqCY9+DqyOh3VIVxOpJCEyCbwMrEgY2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xkpvMc3a7ABBEbfOMpEX8no9jRzT0ySKZMWCKPT65IU=;
	b=G4rdTGi1fP3mZ5tUdEv8SBFpNoo2Y7Ce8Iv2Q/TDW5a6chUvFX2zt1bhJSFAtrHD7BEd
	 PemhnO5+aguKI9K9dNEvLfKtooojq+Bvo1P5FqvF3UadO6yMFvPOWqAAaWoDfUQ0/vEai
	 fRphcKPkJDcAHzN4NweDYvGM5msdeKG6wMwmugOum5UNVvkTcLmj9MvxW3ONhJwEvlO94
	 ware/emuTPY1nyZGDwExildJKXNs6YFocMJVRyq2PyboirXFNkD3su9yyUiQzvOfgrys+
	 7xFROhy87q7w3sfulIqzK+xJPt8hynpXDM73q+Bf1vLE6Dsh3k/vNZa/EXW9L47wiiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BoIGpFnH;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B540E606A327
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 10:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B540E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BoIGpFnH
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3874cf7625cso2526966eec.0
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 02:54:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797159262; x=1797764062; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xkpvMc3a7ABBEbfOMpEX8no9jRzT0ySKZMWCKPT65IU=;
        b=BoIGpFnHZzRdGW/rzFrf1Ajx0/QLKTgs0O1/LnNo0Kzb+5sfzbWH+Wok5B6MpxNDfs
         C+VAW87dGgAAIb0CNjKR1Qwf0cMgMbxsZFichgXLtwL4SMUbClifH9TUxJWCfi6xlIj+
         rlQlC8lJYwwGH1GC15cSErVb2B18lCcsOSmnE5rIidHDW4A1t52N4ezV1GUOptN3k6e2
         I+2YYGVWjWWKH/edBMbAX407H7zLkKcX8zqRVnXO677/iVymlUt5wBxEGcw9oC5Aq2xx
         5a2DQqCMpLHjGO4RLj7Qu1plJQWZmJTsMkzZtpOPEksWmb+fIhs0a7wnzZ08TKcAzVf+
         khwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797159262; x=1797764062;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xkpvMc3a7ABBEbfOMpEX8no9jRzT0ySKZMWCKPT65IU=;
        b=TucrGWrs2ugmZg5RB1ore6bO73Gk/Zsh8+GLoqZrSMGyzjQKZ+btV3NwT0vhpy/tNT
         38yY4K9X5trxZsgNZCrf8fYdrBIL40/rWr/lRg/zeBFGYSHXOQORX7mqWyA0sa2UdNsB
         nj919WuWPSAnCX/eZsJkAiUukNHc36S9XATqphQhyqvexD6G15hYxjR/tItTodk1K1sX
         lGjJpFrwUkIkPvOKE4dL6dsNik1dTrsmUZZSCmuml++p0zznqbl7B8hzy1d2NCWsBt5u
         iCod4qUvkuHKpwtSYPsIjjEJqllgwBjSIJeErBUZv1M0QqSBSuoyIt939+UgPbXzL3tZ
         K/3Q==
X-Gm-Message-State: APuU4Z+U3QuP4sE+zbOtX6gV6e8E9gKV1NZ9eKPC2MfQUIQHZuABEPzT
	QlTdFkMNMYcNUvtmos3AVAbsNsf3KkS5SxDj7BbKACMbUUmnywJ6vHhl
X-Gm-Gg: AZFdTZdvLp8mVcv3MxLGzHRrIfpa5xMc+7xjHvmAlne42N7/bmHNnYuIdMvZTrvIsYj
	52SMISpaj4H3urjmO0kpj+wzKcx5nSSJCwHTIIqfEMCyhMOqCH88yTgT4EoPesOTmRsN2BiSKtO
	vHzaLsw/1XRtsOVLRSs6+s5fqEDgdZjavLZPfctoWp+uFwaTGthFY78CCBqF041mCJal9qsW+cz
	TWH1eFZ8o9ySUlgxANrUz13m4D3isAya3qrYY4a43hTl30lcfmf5DycwDQsqiazg0Wiq4dzlsE2
	s+KU8F4fyzFFTQ6yxUeEsG5pN3WUmQcj49nVkLUFxKZGXHdCOh0VrdYJdJSMeCV9SXbf6I72u68
	qKv1YgK5pZYzINYUZQLbJl+SaG3dB0wdsL/POySBNc+W4XkDjjMOGkyQ3Z08F8Kdn8ByF8JMkZP
	AqzPyuJOpvJmsN4i57tva9wEu8RzRPLSdtVj4PJkla7k0o0hf+12zX2yupO3DaNPTu9KihcAKjA
	3NZ2NRXd4f6wGKLOYlJ9ZThjIorEPBdu7jcyMwv/NfP1gTZxhEKiFzWf7aDHVxkVaqHJzNHAcNQ
	vCQFHX0cw+mwAmFI2+qg/iF688pevTspXw7/oMHI
X-Received: by 2002:a05:7300:72cf:b0:385:fa10:ee3d with SMTP id 5a478bee46e88-389fc9450eamr3579023eec.19.1797159261757;
        Sun, 13 Dec 2026 02:54:21 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm29833872eec.14.2026.12.13.02.54.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:54:21 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	nkapron@google.com,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] usb: gadget: uvc: look up the string id of an extension unit at bind time
Date: Sun, 13 Dec 2026 10:53:52 +0000
Message-ID: <20261213105353.239790-2-vineet789thakran@gmail.com>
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
link exists, and drop_link clears the pointer.

Fixes: 08ddd71bf020 ("usb: gadget: uvc: Allow linking XUs to string descriptors")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Tested in QEMU (arm64, KASAN) with usbip-vudc: link an extension unit
    to strings/0x409/xu_desc (id 5), remove two other strings (xu_desc
    becomes id 3), then bind. KASAN reports a slab-out-of-bounds read in
    uvc_function_bind() before this patch and nothing with it.

 drivers/usb/gadget/function/f_uvc.c        | 4 ++--
 drivers/usb/gadget/function/uvc_configfs.c | 4 ++--
 drivers/usb/gadget/function/uvc_configfs.h | 2 +-
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/gadget/function/f_uvc.c b/drivers/usb/gadget/function/f_uvc.c
index c7ce2ce1d5db..76cb5b804030 100644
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
index 8a54a227a770..131981bdd624 100644
--- a/drivers/usb/gadget/function/uvc_configfs.c
+++ b/drivers/usb/gadget/function/uvc_configfs.c
@@ -1125,7 +1125,7 @@ static int uvcg_extension_allow_link(struct config_item *src, struct config_item
 	}
 
 	string = to_gadget_string(tgt);
-	xu->string_descriptor_index = string->usb_string.id;
+	xu->string = string;
 
 put_strings:
 	config_item_put(strings);
@@ -1148,7 +1148,7 @@ static void uvcg_extension_drop_link(struct config_item *src, struct config_item
 
 	mutex_lock(&opts->lock);
 
-	xu->string_descriptor_index = 0;
+	xu->string = NULL;
 
 	mutex_unlock(&opts->lock);
 
diff --git a/drivers/usb/gadget/function/uvc_configfs.h b/drivers/usb/gadget/function/uvc_configfs.h
index 9391614135e9..8d9bfb70cfae 100644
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

