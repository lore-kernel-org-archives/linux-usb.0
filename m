Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377802;
	b=NO2g9x9Zbyu3+oFZ5Tjs1aHIkdjEllGBs5Z32h+e6Vh5PbF0r6RoscZhgy78YlDgaGKT
	 Whynz5Ot59TthMaU0KxftHK0ulylpyeBieWY4ZOT8EetIx9eMrbFwCK0HhbYHxfRuZYUK
	 bvyPLJywUpDhgwYEV++Kdpc7HR3hgrdd7/YRHbxqefaeYS7PTv7pO8lk1dQJ476xuaP5f
	 yX71xRyRkP/3FtjS8shPAIUmZQWZ481OmSTbeulbGQxvN+ca4ayMWKhg0LiDDH4U8/YzJ
	 deNqAQyeEMTiUaN6cNp0bCyV8KTBtLjrrIDRK1S+DgtdIR1NrEWZpwm1Y7djTjRC5Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uB8HnInwcwn4iLXn64jv5jM/XWE5m9wRqt0eFuNNMN4=;
	b=aipn5kscKkWDV6TZPZd2NU6OyOC8+zKiEVSJR876eGQXUdzw47r4J2DSxbfkcFXMOpiW
	 TEoT0urFhmVz7iJGZ0aJokIAvgBAl+kIgYdPI67U5ZnMJI9guCeJXdjGEtPmHircNJQY4
	 YE8j5YkDYjpcFx63DBZhCoA2ZZgphGyb70dJVEkKSpPd9ij45151INeNfU+qeg0XDzXJh
	 bbEwGIR/Aph3T1qrgrRmmua7w8Mfx8Mx+VcM8Bo5iN6e1lzCPRsDl5weGR6FjmZCjTqpZ
	 bosgdtlpfTWFKYAbF2eDSrOmrzUzKLATUcz7YHAbCR/bjyYdlRdNE+KCPnOmee1Dd2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GhyCLJWN;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F277606A332
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 23:36:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F277606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GhyCLJWN
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a4e434818so697347eec.0
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 15:36:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377801; x=1797982601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uB8HnInwcwn4iLXn64jv5jM/XWE5m9wRqt0eFuNNMN4=;
        b=GhyCLJWNI43byxQcil9+GsYZ09U2ilH12AKPhACh9IT+mbBCg+5eeKPxvV3t6ke2kN
         9MyZ+ruEZ2Vw96UeX+U2JSb4ek1viPnhxKaOCYBfxVQBPiLtKHwnR9Lg6kH1LjRlcIQP
         S+9MGIHpkp6sOXjleqUVeI3SWiPEXVxfcAczyTqsH583iEpSgdXuymQo6Nx02ywvlPyK
         7Vwrk1kMsdIWc3kKagsKQcREiPZR9f+68X8QQ4TlESRRv1g+vdqxYEVZdC8/ae7iYu3l
         52gpNQ9+GS7nvFajWoCvKXJVGqYtwNDm2k1g7z/0RvLBtO+teh5cTX8y0WLSIP7uE8mq
         vBgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377801; x=1797982601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uB8HnInwcwn4iLXn64jv5jM/XWE5m9wRqt0eFuNNMN4=;
        b=0j4GiSe0knIXdfE1Y+/Tl4xPBDIHa4Pdzwi7VCsbgx5pplWbo8wnjTR2T4xFqg0yH0
         FdctQHbPYsGlXfDffixmQ88bmqXGv1mr1DO5aExNcygoWUYArfdG8FbJw2PWQKdmVttY
         gOmJVW2hruAwvktAAk3vCOfg8NO+O9M2WJhRgzfPLI50R7V20WnwECfSrnFvYVgUCQLj
         hGLPYUAeUz4XasKNxPs6WDp36RDJRCXoVvcj/2pcmmS0bxnQaxlxBAaiPXeU+caoi9va
         TXwI8kxEW9ahoLQf3qr4RNDtGX1mp7Jx0GcTUK4AdE+ubTL1gRKhFaokT8pRJY3R26Qd
         lzWw==
X-Forwarded-Encrypted: i=1; AL+hErGs/ulXyzqFsqkVEGgxflKehPUfV5RGH8PPvwR2zKl2C5Ulz3dCDYHovbBJHLJhH4Rvv9Jci6OC9bs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGC3ll1sZSF6LqCpACiDVf7ELS8I7ukQrvc19hAOB8Uucpfx9Lu
	ISkCRz2IN8nsRGjx0x9nuW8ZVgQZf/aLg/CH754W+PEER1PMGL+Wo6GG
X-Gm-Gg: AZFdTZdfzEuBT/8/Y2K6jSgtyBeUoAg6DDsnQSkJF3c8tMdhhVRXSwCUfvOVrLrmM7W
	QxDcOS/P5boeUvGZHjOXuAGl9AWoQdvmRKi6t9k4UMZpdRPWhNXaYdc/GQE68GVZfDwBZcjH4G5
	9qZ20ybe9fZDxe2PGRdHQE4ybTLgJeDXdR/l8w8PqJ0RRP3JjbLAhocEJg4AbgE6BV+n2Bz3X6F
	yvT6n7I9kkObsrRpQF3NByJa0n0wFy6HLIVxX6XBIi71Ge43k+9CAaX4o1hUTKimFxWZvCH4SoI
	QOuJ57FtdRUIAzXD1r9iLf0rYMT1mHJBlKYSJJyJJwAesrVCjKS8aW0oxzGWGMKuy1eBtRdmKST
	uI34Xf1/rxnYV2qZkI7h2wjN8KhFrAcZ2SwAgbOIxTKoWLIchFaL4RLfIMUfchlGUH5fgZYMbZJ
	nbeYTiMFkzcNg2+4dUYC9iyANGQcdjvYHZGV1I73WL9ivUXPydPQ9S34v45p8T5kU3DqIIHT6kz
	vECJTC1/WbOk0hFjaD25Wl7nSTEGUM1oGXETuT0kmP5ZJkzDP53RWyqb1CKgaQSqYHDFKGK8Hm8
	eE+Q2+00zUXIffq4sU28WdTTJUtIly1nsYtXeq2TeShKZA9aoyNX8i5gG1oBroARj8mIGZ0yqW2
	M1YGEWU5x2mBj9tGM1zGCLeZFm9dpXw==
X-Received: by 2002:a05:701a:815a:20b0:1b6:161f:b010 with SMTP id a92af1059eb24-1b8eee7fb0cmr300890c88.12.1797377800622;
        Tue, 15 Dec 2026 15:36:40 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm7088865c88.11.2026.12.15.15.36.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:36:40 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v2 2/6] HID: hid-lenovo-go-s: Mark an orphan reply only when the wait expired
Date: Tue, 15 Dec 2026 15:36:30 -0800
Message-ID: <20261215233634.1433248-3-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215233634.1433248-1-derekjohn.clark@gmail.com>
References: <20261215233634.1433248-1-derekjohn.clark@gmail.com>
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
 drivers/hid/hid-lenovo-go-s.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index e77c55fb22dd..cbcd3c7622b5 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -463,6 +463,7 @@ static int mcu_property_out(struct hid_device *hdev, u8 command, u8 index,
 	unsigned char *dmabuf __free(kfree) = NULL;
 	u8 header[] = { command, index };
 	size_t header_size = ARRAY_SIZE(header);
+	long t_remaining;
 	int timeout, ret;
 
 	if (!drvdata)
@@ -506,14 +507,15 @@ static int mcu_property_out(struct hid_device *hdev, u8 command, u8 index,
 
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
+	/* A reply to this command may still be in flight. */
+	drvdata->orphan_ack_pending = true;
 
-	return ret;
+	return t_remaining ?: -EBUSY;
 }
 
 static ssize_t gamepad_property_store(struct device *dev,
-- 
2.56.1

