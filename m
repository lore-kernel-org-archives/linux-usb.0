Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792838;
	b=O++rmELkrD8D1V3Fg4lZ3FePWBwPRwn+fYk83BqImUtPq6UZe7jPGgRonpyl5Sfcj2di
	 /6rUvpWEATgO+A/Ljk9hKBkFbkr7vptOyWj9vHDG+M6Es5NJMS+c6zYNP3q5uzuO4rOFT
	 DmWdOPnq6BdWRezBWMh2GDLfTYqq1hT0luS0ZZU57ceFFo5yWhQGatsBef0muLPLAr35N
	 4sZ+1GY7K8mtG67lBnVKo+P4VmGDVOcoE3VgZwkdqoqW+2dIxvGXs0R1rEFQM4PhCmMQ4
	 1xYpCzlWxXSkxL2NJJBlDoMq8fU6QdoJMwz3+ua0NfZ8uo+SG5KCAuP/CA5hXkOyipA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gcNRt6CnF2zP9mP/5z+ydSSnqf2BQHRVrvNR2x+CMjQ=;
	b=nz2FQHjveQKHUDOT2o10Ax1hEaQJJD+E5jWvgAnau8JT66sL3DeIeWy6hUVXkvRItenw
	 gnF7xurWcKJbIV+XVUD5ShE2KiWjKWWc+c8XIViH3kXq7RcixlW9zeA3lPQ6vdl6MpyWg
	 zqiqLblUJeIqHLXqtmi6uHDI+q0zqVa0f1HUORCQNMq3zc88oN4burIzl0vEvbu6PZ3W6
	 JLlFU+Y53lDxasmLSiYO+oXVuZ/a6WikEiPNvGU+HRvMk7GhWO/uZhr3fPrKTIKtNuiqZ
	 mwuZKj1QU0gsSQM2+Pxbmf9JljsZrE+8Xq6MGfYfIj96omT3WnCk2g/mLleNaKgIXFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yvDJp1ie;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47448606A688
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 08:40:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47448606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yvDJp1ie
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38adbe81e8dso10217977eec.1
        for <linux-usb@vger.kernel.org>; Fri, 01 Jan 2027 00:40:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798792837; x=1799397637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gcNRt6CnF2zP9mP/5z+ydSSnqf2BQHRVrvNR2x+CMjQ=;
        b=yvDJp1ieQutjAkJLV4LET2m5PlR6VfsklvXOpIM1sL9p5FQynkEbG7Td8CkHOTi1Ay
         4BVv2GQBOxSOeLFsMyMgzMD9xPjFwCxFJMgNge2lGAF+1hR/CaCJ2Dubu63jkk3Q/wwp
         T6uCQYOdGfMCQpiczsaz9S95x6et1PT7EsLqgI9L+po+4A8adzXvbWx908oOAnCVttbA
         WBDimNWTyEkXSe2VPg/JXNwPZqDJeXbGwtMzSEc3bcGkubaOIHiWATSJlBWyHNc7YrYu
         6jArEMesvi3cQry4Of9XvWDWk0XPSctS0X+YVqtQ42SXo5DnV9qz2J5eE6LqK3qOkrY4
         OMEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798792837; x=1799397637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gcNRt6CnF2zP9mP/5z+ydSSnqf2BQHRVrvNR2x+CMjQ=;
        b=is/xolFs/3/VK+ckYtBspWuDoHDpEDCUrec4vfpNM+jVk9MTLIcOtSiNZSJF5jpyrN
         lH3B6hj22HEhZxIatAVB99jeZ/bYdvQNir36z96+8HaoUTkEbHYanxKFKBmeTDLjvwOc
         4Hm0rk3B7zqO5ZZyceGgm7K5vtT+6ZPQ0Oinj3RgYhh25dWQthGPlcdwDkya/W4bYof0
         93M8wASzbso4yjySaMpjWHE4NKeerUnWTXGruEfTNXWHh9IEdNv3UqHsAKEqXlQqYVAj
         HG9u9E9JkBR3jE+XC3L3dqHACaBBww+Yh4go73UKW8SQ1gsSmWwEuuu5XdTJk7X9jCl+
         SRmw==
X-Forwarded-Encrypted: i=1; AL+hErEjsn+ToE1sJrYNxk0fRj9qGXG4H0QNQZNYyWyLw7pRfopIDiJSUxEtUSnZC7IgPJtob9pm4YuLJVA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0Aq/fJXe1khQ5KoTnYjSn49CZ89vTMtCfLnB/HfT+rK+wQXeh
	A84IsbPWQvqX05CxeBGGgRea9GqRSS+x05SBWSqdLFuaCGKO9vj1bJ0w
X-Gm-Gg: AZFdTZcwoh5nsKvNPk7z1huo+irTpuEE9MntfSbM4OvT+kHjesDkNaHQg8tbeJ3jRK1
	BKezsqp9sqAuwNQEi33GBq60WrMhZ9Q0RmxSC4xXF/crwVSZWQi8gpY6ZYGxeGBIIyxuqmbGuqN
	aLSxpCpdCPzch4Pg1IwfwAiZ3p/aZ002HQfAvvyU9nlTi59DSIXtA4KMtZOgHXo2O6UUYmQu4Dc
	S4RfLDIjD2gwxOF9UnmoeQZUFJVo+6kxiVTmWSL7N8/fxlmbsJafAaouafdk8VTNIFIbfDTiICm
	o7mMkaD/+qxL0mR0uuJHXd7yL8vZSt4HA/p5Ui4qzYnBX9dP3eIzUftsaKaEufGxLwsWg6o2Qpb
	z0NQu6T57iw67kBh80wCzw9+PtzIIZJezjX9mgjmk0XJUeXCBeHDNSK4FdU4ASqZpMnHfFANCm8
	MOKuq4EyMQUdCMhbzEzjRCabVgmEAyudYWmHEumfZ0zQIoABzQ92Y+fcNKZK9oDBxJ6Rf5gEHL0
	/AWeb3qgw6VLqBWrd+rYPGF94VbhZxxyS4ZfseG8tz57c8jKHPlIvlPjgfwd9D4IG3kZIil6QSg
	tbBpX07MXVoayjragcZ5o3LZ0SfQog6ylZNIg2dnJKalNEr2x2rrb6W6OnESP0vuA1yCH9JrZXv
	nt/8Lt/l5I3SR3DHgcImohxjeVTJymlXHl86nMsBpXGujq7DRgec8sw==
X-Received: by 2002:a05:693c:8806:10b0:38d:6618:3a with SMTP id 5a478bee46e88-38d661800a0mr11510599eec.13.1798792837400;
        Fri, 01 Jan 2027 00:40:37 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm93538038eec.11.2027.01.01.00.40.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:40:36 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	mpearson-lenovo@squebb.ca,
	stable@vger.kernel.org
Subject: [PATCH v4 2/8] HID: hid-lenovo-go-s: Mark an orphan reply only when the wait expired
Date: Fri,  1 Jan 2027 00:40:26 -0800
Message-ID: <20270101084032.2345285-3-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101084032.2345285-1-derekjohn.clark@gmail.com>
References: <20270101084032.2345285-1-derekjohn.clark@gmail.com>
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

Fixes: 6224755416e6 ("HID: hid-lenovo-go-s: Bound stale reply window before reusing send_cmd_complete")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index e77c55fb22ddd..612f994d9ecdc 100644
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

