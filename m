Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525112;
	b=zPgP4xh1bJ2Awgrw9wXKydgxM0u056G2h0wcrJSNpgk/MV+ohiGZlNM1e8PwIb4pO+Io
	 qDKMkpqGhZJT1AspLbMvbRzEMPqYr0Evy4EpFeVJdlfy+JBNjpzkjwK7CQCvEGptKt1yA
	 yu1ZZNgRzUMAqKvaJbpAslB8Ush2u4CdXGhttGKJnE5pXr1Wdv96b8jXEmg6L0qEGynVv
	 6SzjLYCQ1yDkMEWhWq3GfV3v1n7iI2cnffbKtARovOfCYUbShilLEHHRnRYOUbS/ozSwb
	 Kn37KYl4QcxmRwuPNx2DjZaLrtSwwa3/AxkTe0GTyQHgFlxqWLZR07TtimgVhooZMkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dCroW/SLGecJ01yXX4Yvte83cJhX7U6ZmyY7x+t8L4Q=;
	b=YfrboJATpeJjwobcBazv2C5bRSO1tUNLoiebSdPjZYMCisTEcLeNCST58McQx1SmrGfM
	 wpITT9HpuuZ8AJ76IN4zwb8laT03t2qaaccgWCnEclMYD9yqX5ysYnSV2vCVzPOFLDymJ
	 2mH0JEzlzI+uLNwzK/Y2VbyA25/jGlgNuizBpIHJsKpnPUo225wLJ9Luj0fc8g+Czjmrv
	 rUbbJYcPJo5J0myEqdEoEa3Ij4Ri6JY01VyUK6tVQpj1LJEsWMwf8hyJz2R0dK80xG7Bz
	 V+ubnjcGZPpPyJjq8XsjCwnEtDOwC0nVTijlkAFPW4h68kVic9cFRpUOAESuewTW0ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W0qk1YQt;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D82606A6B4
	for <linux-usb@vger.kernel.org>; Sun,  6 Dec 2026 02:45:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4D82606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W0qk1YQt
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38699cf08dfso3203759eec.1
        for <linux-usb@vger.kernel.org>; Sat, 05 Dec 2026 18:45:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796525111; x=1797129911; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dCroW/SLGecJ01yXX4Yvte83cJhX7U6ZmyY7x+t8L4Q=;
        b=W0qk1YQtLUA6eNcCFIL5z4ZrTajEwDZbr7DnNLtk65YOM+VVxHjKZs6hgw7JyEFkDb
         HARc+ERKPnG/M2n+TSJapGrFTamp0L3Ac6lbmoDFTQe0fUx2L944VqiMNY7KrFGIpmEz
         KsyoudPARwedRMt8YCvMJjuxa0+gvJQe2SkJohIoKkHaAeQcqpMSbgXVtsLfhA/1yP0i
         bxWxvovPHK41ssvmLqLITGJRl1+ewao3BuhX+uDuH4GC4iq/xAmCOrCA07lTl0GB720t
         S2zi4/caAUcp8ZQgNJoSty63cOGLhtrVSjlSvUBdWqdGxeAtB/GtyIg6jtGje+QgZefB
         f3dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525111; x=1797129911;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dCroW/SLGecJ01yXX4Yvte83cJhX7U6ZmyY7x+t8L4Q=;
        b=rsfFgjiWkV5qjSRpzqmFkAhcsG4NlwH7dmVP2DAX8YXFvPnxyBT2p95+q3mdT6ZGjb
         JuTxNbL7xuQ92ZeJtxcw61ksuWIC9wF3VD28IrmYmb9W8Le5Sk4JDOQ2pA6KD0cBN38r
         K4FMaz3ArYVg+JjHA8s54SX8lDqPXZbSax6iyy3bBW/nAulCE69FwHkWLvFv4Ffjmd85
         6HmssAuib9p+wTsvfU9sRKbUnpQ6M8cu1m13rm5A7fGN4+eLBzl+gDcZ2yJBRfNWaGXL
         0ZFzSAu96u9gtdUE3Kz/s5/HYxA4mSEIjW/uX0F8XJ5A8zp7XzHeBPkpF4hRwFG6zpvr
         NFXw==
X-Gm-Message-State: AB4q+uFDxlw47Bkq0u9lewfR1DVqfci98U/4EBdSN8dH1OlMiX/b6Wxz
	Lcqy1x3BSGudDYAkWiueEVrHqAKYXh2Ku8FNK/4BkUecksYIhf2GhQ+8A/lTGQ==
X-Gm-Gg: AZFdTZcSHYR/jbz6LEW5ps3nrQNhnoS9HkDAlYfx+yIx3Kbzzm6eXJKQtOZHPmYf7tx
	MRFjp0EN8GhUdqb8uyy/ygb9otB9nmnkIcY/xjDsTe5PJRZZs9wAO13Np5x72/eW9LO+ejOsyeR
	n+WLQ1CzzatrwB3j9FnZBUHp7oe9ns6+65+BOegRdDEf74FLjtBzhFfLOWXUtqvMK9fDZVHWCMs
	2b3pZRO8S+8o8i59tzR/PamQGrfCegez1mlTlWPlbGTRtxgIl1A8EHxFopzB1tYAGsnWcVW0K/J
	HnYaoVBg/vkHltoAstNVd1/w5w8MjDvEmO3CRnWUwcVpHNy65O0fTd/p8LuZSM2Bke/D+B7G0FU
	xRpa4M44oF4+7C57RucCSaA/RZdUVoiymo9pTfvxA2Q5taQr3D64a1Oja/Jcb7P7gpw+UkJA36C
	gPwOzdGoPNRlBOLfn7XAs4u4F7Nd3O3lSrRH35yTkckJx6phcFf98payHJrLCgfs/YctEhwDJKS
	dYr2iPkwDufznywo+7JKcZRwI0ojzqpUPAhh6e/h8tgb7YZ8laLWr5LYAaZm7GGu4WDz7C3ANMn
	gArfusernwEbhewlwE6VVXnAd0eIr++KQ5a09TPwjIqHiPmqauumysrX5K0Y+JlmQRMREpWZxU5
	Q7T+pWCLpxL05fCQwGoxIog64ER+psnAXOkgfczCsteYxbRvfYeJaMzC11XkiO/hajzLzxMHH9S
	pQxNhXB47uLbuvPvUF/5UXIag=
X-Received: by 2002:a05:693c:63ce:b0:386:1920:ea0c with SMTP id 5a478bee46e88-387521b3e38mr5425762eec.37.1796525110724;
        Sat, 05 Dec 2026 18:45:10 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm25637026eec.8.2026.12.05.18.45.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:45:10 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Bastien Nocera <hadess@hadess.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 03/12] usb: apple-mfi-fastcharge: Fix usb_control_msg() return check and timeout
Date: Sat,  5 Dec 2026 18:44:47 -0800
Message-ID: <4417a67b8917bdc41a552b5595ac5c4b1e7487cf.1796524906.git.rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796524906.git.rosenp@gmail.com>
References: <cover.1796524906.git.rosenp@gmail.com>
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

Fix the return value check from if (retval) to if (retval < 0), since
usb_control_msg() returns the number of bytes transferred on success
and a negative errno on failure.

Also use USB_CTRL_SET_TIMEOUT instead of USB_CTRL_GET_TIMEOUT since
this is a control OUT message.

Upgrade the error message from dev_dbg to dev_err, since this is a
real error path that should be visible.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/usb/misc/apple-mfi-fastcharge.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/misc/apple-mfi-fastcharge.c b/drivers/usb/misc/apple-mfi-fastcharge.c
index 81138e9df9ad..9ec4bac60395 100644
--- a/drivers/usb/misc/apple-mfi-fastcharge.c
+++ b/drivers/usb/misc/apple-mfi-fastcharge.c
@@ -77,9 +77,9 @@ static int apple_mfi_fc_set_charge_type(struct mfi_device *mfi,
 				 request_type,
 				 current_ma, /* wValue, current offset */
 				 current_ma, /* wIndex, current offset */
-				 NULL, 0, USB_CTRL_GET_TIMEOUT);
-	if (retval) {
-		dev_dbg(&mfi->udev->dev, "retval = %d\n", retval);
+				 NULL, 0, USB_CTRL_SET_TIMEOUT);
+	if (retval < 0) {
+		dev_err(&mfi->udev->dev, "Failed to set charge type: %d\n", retval);
 		return retval;
 	}
 
-- 
2.56.1

