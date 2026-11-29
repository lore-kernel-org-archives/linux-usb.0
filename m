Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795961215;
	b=OsAZOdm7ZNz9jlJvB0GUu6alJhjO/73tywVsYr26yCam1I5Zygii9SHAGWNliqvJ+bo0
	 +BdkCaxZZXcH2s4WVHzvQFwYxeTuzGKlA86+533SoQleLSxos/VFZ1Xw+fIqiC1EC+qGI
	 sQZmoMiWV5pFF4Ehk6R/0ATiX7TKVLkwL8kr51kNX1p8KlQLx0YiGEjWT/1/HhdwKy1Y0
	 hcPJCmnv6ees6+ramgCzo99gA6ZKTnpCvwdRr78umkXWMtVocRCDmP6WsBkkfGgSsfCUR
	 ztWCYsa1sz29HUceq6j8OKgmtnvqCkG3bwxAlkwj7Jyt1UmmGjaOvaBuyUxtRXui2IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795961215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xWWXISWThF1jLJJrf2RzSl1SbomM0g/uqWUpnE+qjPA=;
	b=W3bsvpmOJXeftVzxzyJ9JBU8ISgOqfRI8m7Mxmm86CTs+bQSexbVoJPjxb4oDQzraO+J
	 W6X7qupSpQPQaMKoD6xx63/kFAH0RwhopcxR6oFoJdHBYmB4y7Fs2cbLMh86kiLie7Gpu
	 J8P1cZ1jbPnzxwUK/ocFqwv/fZLAiYAKSdxTnwjJEGDO/vLPMH+nJ6XDlOgS/Ao6Tk0dC
	 twbV7k5xsOhc8mRqPM55sKeo1WyxBihBjZgjYB6gbl8ceQmN4rsCev3dKUVeB+8/58TM1
	 apiojBxXhyYDCjUNWCCzueveLDlE4PFA1mRokDklBuc3R+k5VxbWrfWID1FuzzUzYFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VuXDk2Hx;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E30D606A323
	for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 14:06:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E30D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VuXDk2Hx
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386c336eab8so6424840eec.0
        for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 06:06:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795961214; x=1796566014; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xWWXISWThF1jLJJrf2RzSl1SbomM0g/uqWUpnE+qjPA=;
        b=VuXDk2HxiHeYMD5gIcsBJC9AoB/p1g1ADphD8RZfFkFxC6QjL6UmqDKOSg0vOp7x9F
         72RUuBzV9FmK+Ljg2PXVh3Rthn9ZINFdS6CStctIEgTd9hFouCV3f1uzpYLWSMBH/Vwg
         eFYJILOi6uFfXuKnvZd+6PZIoBDd/v9zSsOn7d7OyV39NbhoS2VW/SVntA0zz/l91uH2
         IQPxwV46ZOzF74fZ9BAX73dZsXBRVzHGdEvC6z6+uegohxXTMzs1GWvu5Z+XnAVHtuZx
         7vmY5pTmBT9o5AvMiBWfuzV/aEccZQZhVWKh16opmaAO3LyQTikN+oiz+llmtql1SJUy
         XGMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795961214; x=1796566014;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xWWXISWThF1jLJJrf2RzSl1SbomM0g/uqWUpnE+qjPA=;
        b=PTAfKC+Lw68y/hpWTQgxNczrJFAFV6yqrkkmLEm/kxe59X9wQNYld7Abg/tUNQfKHh
         nSH2e/L8s3C/p+CX/rmXbzXEUp91iM67ipUEiqPxPuRPQgGuU+/TijvedhimH2h5SdsO
         k6fBTF8dFupPbxRbLLCn6r6IglRiSauVMlOZQVrmrOHGCeelh9hkEzpvGLltIPOfcI0a
         4WAvbOq6kdUcwmb9ZIuKX4j4q7kXTNp/4yO5pzD7zMIDIP7U0biNk0z0o8CT/LykWWQo
         HLqSA8bgl7slyhcEcwpLgDeSGFpyTHj19sL00VG848W+ntCg+VBlMc8XpzfnRA+Vbkv+
         PJ+A==
X-Forwarded-Encrypted: i=1; AL+hErE1yMkAFtspA8AJlfH2h8yMShYvE5Y1kPVZJAaQB9GOoHXIltV3h7dKjloyrzMCgAcL9i8YmBmHVt8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hmnU3OQZ9ALtGPMPtuVuOjVr8N0fI70PZyCfj8T38Z9ow8pnD
	pv6d1Ke4hW5HSfu/b1MGJbgPSsm1AdiKRzGDIwwiHhofMB5r1EeqsIWw
X-Gm-Gg: AZFdTZcfa4tPLiVtWfvKKiQVOzVFbSJaOBuIg2Wnt5wCehlsgECLrNHTLFJoCu75rAI
	m6aLcwXQr4PbMi7Ls39c3aTB7Ku45MGT0Ld9yDAEL+MkqOTYUfPfIDvWZjsS9isQD7uJBOgvDEl
	RLPzzFQgwX2IkO9WWJk3v+czSJZ09/AZ3N+dTyTvlEJp+5bw7EwdEvyzwYF6SootAWBWh3QBWHS
	1wd1hF9z0aDzhnOpVx9pOLjS0SFIZo2B5sUyOuB1+Smsb6GiJk1wGg5mQnk6tFjVafjGzWOLeVO
	Dp/fp9nGL6Vi69GYzpT9lFEXRPvKQSFS3wykpvprjCgk/KSfWEZjdH0SdEsTJr6n2kcq8OzPe06
	1mU05y7IVLlL9DoA/rtDHQq3G+RobFnYho+JCBvbJF9NgdvyqLV8uHwQtCl6M8tWjrC+wyKEzhU
	PU3Ew9jslfblNA1NtecCfgbkpj9a+SnJJu5kZFz1E0BPEjsBLj9texra/NBZ1ckWk202dwS3FeK
	mdpCh6xDBWcpSIgyRzB7VS62upNjOK+83SsS/Up1NJsrfYzNLRs5KI3Gx0KOuxMJhPF6GM7kQAw
	+4P8UKualQ1Ci0feZxL18swng8zWHxMaGiSSupDB5LvL/jHno9pOsdQ/MFjj8dcRqx5TXTCYjj5
	6ngMDKuk8XydahfGLKjwy9bXONHtmN3xlwkrnFgZ8py2t24SBOocB1/OfSA==
X-Received: by 2002:a05:701b:2319:b0:1b3:a8fc:6306 with SMTP id a92af1059eb24-1b55247e725mr26457795c88.6.1795961213927;
        Sun, 29 Nov 2026 06:06:53 -0800 (PST)
Received: from ssslab.. (ssslab.skku.edu. [115.145.172.159])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm71191594c88.12.2026.11.29.06.06.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:06:53 -0800 (PST)
From: Jaegyun Lee <dreams200260@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Jaegyun Lee <dreams200260@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] usb: gadget: f_midi: restart IN transfers after SET_INTERFACE
Date: Sun, 29 Nov 2026 23:05:55 +0900
Message-Id: <20261129140555.651497-1-dreams200260@gmail.com>
X-Mailer: git-send-email 2.34.1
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

When the host sends SET_INTERFACE for the MIDIStreaming interface,
f_midi_set_alt() calls f_midi_start_ep(), which starts with
usb_ep_disable(). f_midi_disable() is not called first, so the IN
requests stay in midi->in_req_fifo. usb_ep_disable() gives back the
queued IN requests with an error status, but f_midi_complete() only
resets req->length on a successful completion; the -ECONNABORTED/
-ECONNRESET/-ESHUTDOWN branch handles the OUT endpoint only:

	if (ep == midi->out_ep) {
		f_midi_handle_out_data(ep, req);
		/* We don't need to free IN requests because it's handled
		 * by the midi->in_req_fifo. */
		free_ep_req(ep, req);
	}
	return;

If any of them was in flight when the host sent SET_INTERFACE, it
stays in the fifo with req->length > 0; once it reaches the head,
f_midi_do_transmit() returns without queueing anything:

	if (req->length > 0)
		return 0;

Since nothing is queued on the re-enabled IN endpoint, no completion
ever resets a length and MIDI output from the gadget stays stopped
until the function is disabled (disconnect or SET_CONFIGURATION).
A writer on the gadget's rawmidi device blocks in snd_rawmidi_write().

To reproduce, fill the IN requests from the gadget while the host does
not read, then send SET_INTERFACE(1, 0) from the host and read bulk IN.

Mark IN requests given back with an error as free, and restart
transmission after SET_INTERFACE.

Fixes: e1e3d7ec5da3 ("usb: gadget: f_midi: pre-allocate IN requests")
Cc: stable@vger.kernel.org
Assisted-by: ZCode:GLM-5.4
Signed-off-by: Jaegyun Lee <dreams200260@gmail.com>
---
 drivers/usb/gadget/function/f_midi.c |    4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/gadget/function/f_midi.c b/drivers/usb/gadget/function/f_midi.c
--- a/drivers/usb/gadget/function/f_midi.c
+++ b/drivers/usb/gadget/function/f_midi.c
@@ -299,6 +299,8 @@ f_midi_complete(struct usb_ep *ep, struc
 			/* We don't need to free IN requests because it's handled
 			 * by the midi->in_req_fifo. */
 			free_ep_req(ep, req);
+		} else if (ep == midi->in_ep) {
+			req->length = 0;
 		}
 		return;
 
@@ -412,6 +414,8 @@ static int f_midi_set_alt(struct usb_fun
 		}
 	}
 
+	queue_work(system_highpri_wq, &midi->work);
+
 	return 0;
 }
 
