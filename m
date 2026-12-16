Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447043;
	b=X81sPvcYo1bOXJUAIwzPSg/O9azmqNTwaifgOsSK/adDxr1bvkbfLqHXn28rq/i2cYE9
	 h0cZYC69gOmCZN44myb0dOtpwXFD8WLSbpg0wkXDeyuPtOO0Kxtmo6XD4luOCBx0S11GC
	 R/EOOGmxi/2SiZjgYlLSehT6h6/yHtLGr3Jtqky8GPzAAqRhOS1iPeEg/rl6+aFpUT3IM
	 ba0K6wxQaHEq21XcjvQmwlAtlYC4KDadQFEdMwHnDfeCayJsy+q6xeEqFvdd18tu5F7mw
	 MxH2kfP2jBgVIK7HEnbb8pxZ2pP9XO2I3GByngEEsB44L2cIWYdj9KAAYWvv07F73pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XiP4jPBZGt7dsewqbw6mnaJP7RdH4t0NMY7TXQ1kCYA=;
	b=SEqLDFBf3dqJpUdxwkGKSlJg8+kv47qbyK7vgTkOoqJkhm7pJ9mGYLBYkwoOCG63K0M+
	 OSVuGN7NwYxPGuul2TJ0CRJxyBNqScP1KTBai+kcRTmFEqXb/2I0KaOa5nfEjjhfsIIeC
	 ponj8ZVXm0UnMHvP1QKFRuEZQp5D5Een+mpMBjyhTVJ3DTM4ySFS+XDa6xUZW+HlKwayn
	 1jxq339EuX1+kF+VEVZ4O1H/R7dDkD60RS5sZMzAhsfhWIIteoDBQgWXYPHY/7cD+esqH
	 Jdj+A5Z/s9b8cHcKIiX/c7tW2MqjnpMRp2tfMyJhbH4NDaKFn7lQvE8FS40KYAUtnBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jOzdwrQY;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBC09606A32F
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 18:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBC09606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jOzdwrQY
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a18d15c4cso3567671eec.1
        for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 10:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797447042; x=1798051842; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XiP4jPBZGt7dsewqbw6mnaJP7RdH4t0NMY7TXQ1kCYA=;
        b=jOzdwrQYwRrQAuq2X90joKJrXt6IFX2CXF4DhVxYtG/kD/nlyfcnb/bTFELjRVifc5
         HsasFf7lDQyciPHaEYLB+9Cf7U5604yuYL1aUnQyiq4+nV5/LCsSwuQhDxRfx6G55QSk
         c6f2QX9mtJjs2WHZ+2CLdu9Cc5Iivr2IEcgbDGYlJH1mgMR7DARnLgFa6T6sHf3U5s30
         6P2APVM0U9rLgpEisTT3xJRKwLSF0VJocOhdgqcqhJoQcZu80YFYeHA4hZCgao9M0oCe
         XUnHdj+8zVtYT1+YXFLRKtmFEzDLjrCqNjeneEaWdDGZWv62Ldvl0mqMcI8C+icxwdAU
         Pnjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447042; x=1798051842;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XiP4jPBZGt7dsewqbw6mnaJP7RdH4t0NMY7TXQ1kCYA=;
        b=B+AOFsrjT7d2bZj4Hc64hK6tzXzO2CrhgoW3BqehkNFvCM2mb6Dwxoj9NOHp56w9Rx
         dPmd1dQk3ZMg+q2bOKaJ0z+nxvSHd285S0lEN144TEYNa5B9Gm3Qz60hczDrJ3HkH/FJ
         KDaG3C17NR04C6a13yI+GjCvOIlUhDSyIZTd/Nu250ie1tAeWgIDOom0u1Z7ecUzSL7K
         Lzx4XO4Ksm/2ArMU0ZASbd+yt7hQU6W20MulgLavGzkA/cfS8IDomTaV3aMt/dWU5GVQ
         IQHEj1bJJgpuwgwnbvXeXduLjl3KZmImwKcHTYJf+P7qSrCW//sO+VE5rlZPzSW02HEX
         8UuA==
X-Forwarded-Encrypted: i=1; AL+hErFaJvJb7rWAdcuMAMOPUmh5dGoBrx0NBcAvnxf60kn1zkx/SIWicU76o3FoAtqgUhqv7tMvFg7ZfLM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFS+ctgeJ4MfQ16o/Gw3h/2AKf5X+zB+itF8AfrrDM7WaMinZoJ
	rDrcWXcxyxDcTEf9zFVcK/FKQXr3/aOnnVEp2araKHYANTjs1fD/n42H
X-Gm-Gg: AZFdTZeNlxIt1DuLG0tipD+Mj9LwOOX03GaUjb6USPH8A2TUus5AQQTsjoomnzhtgVz
	JcgDKjVwj+TpeJFMlrlymsmTfxZ1GOfPrROmCbEdf3sLi1Wkjl9WeLPdztk4aZSnRbTdADzVQQv
	EyVtHkVAgBpFMfdZmA9JtLDI9MovnUsd0bLYdlmIZFXxTLc5TQ/S8U9acWiTM+82p5c4UW5gvp5
	OJHSTFsbLK1vEysazJze7CUBM68DCxroEXANrKq+lvGHB8iMqjLNFB8XRVzKXfm6imTQz4Bgw0W
	srYyOXO1avd8mvs9MUsZsVhWXJs2hmDHnIzpyKT1IJEDO/Z7wrUqWyeQDkOghQZTedbs4iUhVKT
	2bN/hpzbRbYGsk2un7GHQKXX9cnpmdbisXyfs2jcdVyacV6/09xJmnO1YKtOZ9FiPqehVYRLkGN
	tZHVvCI+knTWCjBLBxt2BwJk09OKcTjAoNltKAki6pq8Z4w9Qnfr8bjBlitBcvklqy3Jcm3U4Ky
	QbJ/HmUOiW+PDtY41OKX0uqKGqYM4ZQjwz8tVg6zuFTLw2OLQvPtecefrzLHvHLFcWvY6/jwnTS
	baVb2ANpvHMO7EeOTu0cmFr7pdXDqvYQkIv2JVE06UH4Sv6SKhtDEx0DuT3c+8P0NV/sFVCyql3
	gsXql20F3yzrT5NyshEPZT2d521snrKuVTB50cNJW6CU+Tj6mqIQ=
X-Received: by 2002:a05:7300:b50d:b0:376:b957:bfb with SMTP id 5a478bee46e88-38a542d910dmr4783577eec.17.1797447041856;
        Wed, 16 Dec 2026 10:50:41 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm8686567eec.19.2026.12.16.10.50.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:50:40 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v3 2/6] HID: hid-lenovo-go-s: Mark an orphan reply only when the wait expired
Date: Wed, 16 Dec 2026 10:50:32 -0800
Message-ID: <20261216185036.4054918-3-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216185036.4054918-1-derekjohn.clark@gmail.com>
References: <20261216185036.4054918-1-derekjohn.clark@gmail.com>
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

mcu_property_out() marks an orphan reply whenever the command returns an
error. A reply that arrives with an error status from the MCU has
already been consumed. Marking it as an orphan makes the next command
wait 25 ms for a reply that will never arrive.

Mark an orphan only when the wait expired or was interrupted. That is
the case where a reply can still land after the completion has been
reinitialised.

Fixes: 6224755416e627badf69b330afec9ac6b85e5098 ("HID: hid-lenovo-go-s: Bound stale reply window before reusing send_cmd_complete")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index e77c55fb22dd..612f994d9ecd 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -463,6 +463,7 @@ static int mcu_property_out(struct hid_device *hdev, u8 command, u8 index,
 	unsigned char *dmabuf __free(kfree) = NULL;
 	u8 header[] = { command, index };
 	size_t header_size = ARRAY_SIZE(header);
+	long t_remaining;
 	int timeout, ret;
 
 	if (!drvdata)
@@ -506,14 +507,14 @@ static int mcu_property_out(struct hid_device *hdev, u8 command, u8 index,
 
 	/* PL_TEST commands can take longer because they go out to another device */
 	timeout = (command == GET_PL_TEST) ? 200 : 5;
-	ret = wait_for_completion_interruptible_timeout(&drvdata->send_cmd_complete,
-							msecs_to_jiffies(timeout));
-	ret = ret > 0 ? drvdata->cmd_status : ret ?: -EBUSY;
+	t_remaining = wait_for_completion_interruptible_timeout(&drvdata->send_cmd_complete,
+								msecs_to_jiffies(timeout));
+	if (t_remaining > 0)
+		return drvdata->cmd_status;
 
-	if (ret)
-		drvdata->orphan_ack_pending = true;
+	drvdata->orphan_ack_pending = true;
 
-	return ret;
+	return t_remaining ?: -EBUSY;
 }
 
 static ssize_t gamepad_property_store(struct device *dev,
-- 
2.56.1

