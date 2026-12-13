Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797164227;
	b=umrQzjiIo2FMQdA+L70kaPja9XCxTvfaj0jbETLD4ydIevaqjpgasukm7w3cLqYOW1gl
	 93fo42gFsrTQHiDelEDVhTELQQCsSBGZZicZ1P2NO8FyYrSOZwYFXf2GLX8rs3OedW4Tr
	 d0oTpke62mNN/n61Mk8GmTUc5GLs2o1MxEUQuvgIyxm0MLHwty87MsOoBEQQDPYGz3JCK
	 uwzA2Qf5OgqHW3NdoPvFQaUHp6WzpjAIdovotFp9b6PFbqxYlQaB+AiXkaIpSQvACaucQ
	 TKkR7SvnuH7hMvVAqyW1Gy6pV1Nv2bHzQXHd7hgpsWDqUmGa36pr2vLnMCvRSCTQXqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797164227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jrYlOmIoepI/RXnCw6dY9S5gDMGiqAlDXpYmYUxnRSI=;
	b=NPxOAbM/O4FxxqN1vHiLMsfGDPzShnJLQJxeIO4cjQ5JOpp3EVC0S+4b5Xux9GV5H0hW
	 7kQZxM988HV6i3rGf0cF37LxSTm27ZqaKZWN/jq0M3ajbMJU4XFWEtzqKxA0c7VxvRWMc
	 Cj4wN3e8VwlEYAfuPBQerB/zV06PKHaeKVcIAYxxfwC9KwJQb47uL5zdw2D5VXDgTnvDj
	 949ivQeoOJ42ve/Qcm9KMRpkhR0eK1WlBvZMA/KKZt0ht8vDPAJ74SHNkEVdl1a57OdJ2
	 kuiPMkd+ZhaYrsEvfl06bQSQQtqOsx00YUcZ9Ipzy0fAzjS45EQPyfOPRexVT5ptyzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DFTQJhaV;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 672CC606A329
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 12:17:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 672CC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DFTQJhaV
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3874cf36e63so3661437eec.0
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 04:17:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797164226; x=1797769026; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jrYlOmIoepI/RXnCw6dY9S5gDMGiqAlDXpYmYUxnRSI=;
        b=DFTQJhaVk9xTSvyJ7SAmgU7iHhz067MXeiOcAlxZK3CY1mf4JsSdm/WlMJ7jslrd7Q
         6Vj9u8TZM3yMXuYm+LxM3O99Q69WN9gAv915YI6OCoytNxUakffx5Wo1kXcBMVNQFroA
         x9ABi1kcDCfByn/JsirnehmhJy4NIYc/1XEV8e+hYNgSqa9dwfzkVzHlpkoSBheSufZg
         kmCY63zSL3XBcQ4K8aJjYKSlAkWC6QCWs9+c5VbO7WCnn38zvpHXMFhjMfz+htjS43sC
         f+3ZB/efDF6Y/KCL0/K4jwQ4eQyDgWxjROrn62x5zZe/caIZ9ZCKXEDoCpyC5DxQT/jW
         11Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797164226; x=1797769026;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jrYlOmIoepI/RXnCw6dY9S5gDMGiqAlDXpYmYUxnRSI=;
        b=KPaWAj9/HuW6aBAfh5LOGKl5HCfJducuq0aXoVOMPPvNSpAd707aKIlz2wzfpULc6c
         vNlBXlck66SvpGml3q8Pc3n/5UV0gvkOPFWhIlzlfXG25uPRf6WPP8xVAVQc1MBuYT6Z
         aW2skeKbOxQa1KOkVKBFsGL+DCuB4/rTMSd0+Plec85rRwWMnHF0VrutmWHscOXt0y0K
         zaWEpQX4mqdiW8zjwsv2g8KDhLvCxpm006xwgXJbPh+1C8HdxMea6zoe0Ga5Kx6UzX2I
         ZN+UghR6We1FszKAtNY/7ma0l7oq0JY5LqbrkzuUOMKcw2yx3m+1gWOKAk3HfxeLP6VL
         uE+A==
X-Gm-Message-State: AB4q+uEC9hBMbGOVcQS0sREBsJmI2YI9sxfqtVp6CqsRAO3agtUNwaUi
	AmNyexAtLlNI/dv7tptmVKuGp1PtObXn+UEr2L9qqtAIJUj+JnSDz5t4
X-Gm-Gg: AZFdTZczr3phnbSLD9EsyscXjqXE+u/AnhTtt7ngFpTFSEJy341A+nt+sqesuht7oxL
	eLBIr/oBe3MUosVfbndwlDLpRxQkP8/m2ROqTYGwKQA2+qCUAdNp0s5RNICxrSbwULbF7KXT9CD
	Pd/IQCAqoQIo6tFTN8ETT96qj0ekVGZTIsUyj5p4nyx3X6DADr4VD6hWTeedC1lscNtJ9Z4bpPd
	UJc1hFXZwiSOzvag5q7NUwrS4A8J9/+Ocrx3a+LG/R48OA4C9zUQGzZzHeKbCcdlbEOZB5oby0G
	DBbGBQvuPQJnqFfHvWgeLCM46+1J9O0oL+xQ8wGlIrceCDCp6r7+UvioxAxHmlRH7n7UkxqMcDS
	STHLIV7jZ5zqQQFQIMoVGLcwUkG2o1UMztBpWr3S1NZYRnWfsD8KZp4x/dCUu3UJdNPZkEK4MWa
	IasQw3uBacf5ScmA8hz1avWHLwoVMkD+OHIlbGme8o+AcYfk7OU9OK6uD6j+l8gdZRoRryEntVu
	45alqFWrTtyFomG8X0aj2E7Yt0+3oM6z93oH6pVuZj4tIXzQBdK1NZO3LXRfxOuHiW0/5PB8nms
	BpUM7sq530VczoHdhg4JroBSaJJnHKCkdJDswhJhD3Y=
X-Received: by 2002:a05:7300:7b81:b0:386:a193:7eeb with SMTP id 5a478bee46e88-389fc97a3c3mr3513011eec.30.1797164226564;
        Sun, 13 Dec 2026 04:17:06 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6a2sm17299630eec.9.2026.12.13.04.17.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:17:06 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	hansg@kernel.org,
	sakari.ailus@linux.intel.com,
	antti.laakso@linux.intel.com,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] usb: misc: usbio: return the error of a failed control IN transfer
Date: Sun, 13 Dec 2026 12:16:28 +0000
Message-ID: <20261213121629.415179-2-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213121629.415179-1-vineet789thakran@gmail.com>
References: <20261213121629.415179-1-vineet789thakran@gmail.com>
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

usbio_ctrl_msg() checks the result of the control IN transfer with
"ret < sizeof(*cpkt)". ret is an int and sizeof() a size_t, so a
negative error code is converted to a large unsigned value and passes
the check. The function then goes on to parse ctrlbuf: usually the
header check fails and the real error is reported as -EPROTO, but if
the failed transfer had already written a matching reply header to the
buffer, the stale payload is copied to the caller and returned as a
successful reply.

Cast sizeof() to int so that a failed transfer returns its error code.

Fixes: 121a0f839dbb ("usb: misc: Add Intel USBIO bridge driver")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Tested in QEMU (arm64) with dummy_hcd and a raw-gadget device that
    stalls the control IN stage of every request: probe fails with -EPROTO
    before this patch and with the real error, -EPIPE, with it.

 drivers/usb/misc/usbio.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/misc/usbio.c b/drivers/usb/misc/usbio.c
index 7b5f8669aee35..ca3ec1473253a 100644
--- a/drivers/usb/misc/usbio.c
+++ b/drivers/usb/misc/usbio.c
@@ -184,7 +184,7 @@ static int usbio_ctrl_msg(struct usbio_device *usbio, u8 type, u8 cmd,
 	dev_dbg(usbio->dev, "control in %d hdr %*phN data %*phN\n", ret,
 		(int)sizeof(*cpkt), cpkt, (int)cpkt->len, cpkt->data);
 
-	if (ret < sizeof(*cpkt)) {
+	if (ret < (int)sizeof(*cpkt)) {
 		dev_err(usbio->dev, "USB control in failed: %d\n", ret);
 		return (ret < 0) ? ret : -EPROTO;
 	}
-- 
2.43.0

