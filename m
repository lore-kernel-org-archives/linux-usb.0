Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525114;
	b=f6PIYsbTeVqBap9dE36y5748zvuS3UT20+SojfCN0THobhuT9cA9XGDnrYl8f9HzYlgJ
	 FIuTN81hzPBv4ydv+oQz85Z0yXthtrJczQT6+pnOu3Jsa6/wsx4tjasl0nPvMiaDYKW9u
	 9RCxSRmMz7SxX9nz0qusqOMlIYqXLDVL7aVJBUSQ6tfxmR8vKHvPG5+MHqHulwextu0aL
	 GJPKwpclpUSv6NGoELNtj8vNYi/jc5mxhwD7Raf7prlyj2CJYUuWQ7vTiy5jnlWFtegHt
	 1uu2QadPdi0gxVJp9d+KulIN3FT+jfEx5ab9pSEB0MT5BMGw37F2atk2Nj4UCZ7gaSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U0d0IkwcDhZ2q4wYqPBT2ploe7p9p6mEKsMGlIPpUEM=;
	b=IFjSD+RDC/1yRMOuCZq1d9EfZYLXavEclytI71nsAP0mKDhwuTWgrsw6wQ0Zvqy+Zewe
	 OURhukTFhgGnG5x2Hwj0XDKpOsLXT0foMwabhZlpJ8vR6ZprjsNyeTf50kP53SUvdRrNB
	 +wEpoKUTRsZT0N5vdOV5/z35VseqICbQavRLR90NWhrPkCFF8v1mAgVDve2u0jv/bgOWm
	 NlPOkwjRqjggl3uIk3WH90VZA9Bx2IlBMr4Ln3ZuKM4tnBiUkjxNX4jfSOE3STd4GhBOn
	 XLia/X9CVk5kTkFzudifbS+jnX9LlZoYdT3uNa9iFt9GY37fdR5uMxx49N05ZYUJe9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NmSemUu/";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27E2C606A6BB
	for <linux-usb@vger.kernel.org>; Sun,  6 Dec 2026 02:45:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27E2C606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NmSemUu/
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-387486ad5abso3628287eec.0
        for <linux-usb@vger.kernel.org>; Sat, 05 Dec 2026 18:45:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796525112; x=1797129912; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U0d0IkwcDhZ2q4wYqPBT2ploe7p9p6mEKsMGlIPpUEM=;
        b=NmSemUu/V6Q+bDUQrfdw470mgT/Led/kDQ1Z/XJfTluPm3+RK/Fz2mO9z+nIJWiJJG
         8G2m66gMGSEFQfwj4pVYe85wwZPjiYeUz8/fZy0a4wLwGvHODRgQ5pwzlCxajDkaounm
         n4QxylW/5ZHQ26SpKFgRym2MfljX/jdg30JGL7i+eDbBHvzTTHfgP6N45M1+j+XVajDZ
         iSW3IuSgNHk2wFl8xClp4voM7xqQWeGdA0ccuudJnkg1nxk3k/64NAYlOdnEc/MQW3yi
         ZTat0WM2RV0WPvS3v/yetqIw4ltJv5sz8qyH+HhpyHHQ/+GawqL7/aIw2YDsjSVBRtsI
         ygZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525112; x=1797129912;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U0d0IkwcDhZ2q4wYqPBT2ploe7p9p6mEKsMGlIPpUEM=;
        b=ALmCle2dF6+ERhmeW/eB/CNO1cbeI2sgpkmMcGn2aoJPWJ3BT3gj0p7OanP5W6qMZ7
         NFQ2KGFeRvpSeLwtFdqSzr9pxZkUTmJI5nrM8A0g0zRsGrjamk615DnF6CoqmqLUBQGb
         lYjObktw+uogY2S6HDpGHfiiJ0yMnSpnI9xqW7V3pSH/MwXsJ4cIoBpdCZq/8oVdI40R
         co/KVCi+HFzMrorvJ6TMGt++/86jjwKMGtAItnsUPvWV1JplnSxOaHiKTqUTCmrDUxA4
         N9M4xDEbOBJNjjf2lOP6Xck6GDV1NrwEerfTDDimCz6Pif12DGHOP/xccg3BdFYAPF11
         WuHQ==
X-Gm-Message-State: AB4q+uH71KKaW2j/YMyLNxu6CyYDFDcYuwQKue6B7IbnT0ekQBSzPtND
	YMULT/RCENvZhsPsEIsolC9GEuG45GFDbSi8YgAdzq5ByZ45p27No+e+
X-Gm-Gg: AZFdTZeTUN7OlMZUVqZyu6GSsHk2axUabCKORDQapYWdZASOnmwDjcp4CbLRH+Ee5nr
	oB/wgfNKj+QLCXIfmTXIrTso7e7OCGJwh7/rVhtfRn1KL4dKsDaKmFU1KODQNWVSp56LXs+5HJE
	qa9vJGWT0M5Zxgbb7kLvxJuwE7P54/I7TBjdGoUXMmCw/McadoYEhw17VizNaihxgFW/wcDgcC1
	o4j+Ji5qnPrQ+e9TkXR7RMQFpJ2s8BG0o+muWNH+M7u1yWeYo31ncFzFN459m9UjWoO2E7vIOzh
	+j3hRO4n7yh/LKMQGhPrZg5t5DrjxvsEbztRo3kQy/qhNH9H0g5r1rFLovNZL3+U62KTmvZzAWk
	QH2yQZqyO8O31i+0fiOCok9fb/rhR2SDkLlbvM2g1YrmBJqg0oLVGuWu82xwlPSPOlLHU6NxlaE
	v1hQnL72vPlVXpoflpHVMaoQqfojmBHrmZHgqvgm/8Bjg6o36gAhDqHjgsyCRY9ntOowJv2T8R1
	+ZnyhL7mKZP8An9LG2iyAmYbgogBEd9M5LSSihtJ5XZyL7KRXOEvLOJEOZo+GIXYZgoKBTdtAd3
	SLVYmgZ+0DbRIS3+ygQmZDVbkf/a0WL8nG5XTzTvZUeXqFfTG4R48xe6LL8MYPt9ows0ou5xIdf
	E8EwpLFi80CC28JUQB9wE4MWT+wjxjqYfPOIcw7/zxi0KZXzKLph4bScQ7mOX2qX5fV92f+CMxV
	GDPw==
X-Received: by 2002:a05:7301:188b:b0:387:4814:2c64 with SMTP id 5a478bee46e88-387521c3639mr6851738eec.24.1796525112221;
        Sat, 05 Dec 2026 18:45:12 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm25637026eec.8.2026.12.05.18.45.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:45:11 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Bastien Nocera <hadess@hadess.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 04/12] usb: apple-mfi-fastcharge: Use POWER_SUPPLY_TYPE_USB instead of BATTERY
Date: Sat,  5 Dec 2026 18:44:48 -0800
Message-ID: <646eafedd084ed43b2ccc078d9881b52c7121342.1796524906.git.rosenp@gmail.com>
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

This device is a charging control interface, not a battery. Using
POWER_SUPPLY_TYPE_BATTERY would confuse userspace.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/usb/misc/apple-mfi-fastcharge.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/misc/apple-mfi-fastcharge.c b/drivers/usb/misc/apple-mfi-fastcharge.c
index 9ec4bac60395..63ceec5c2c3f 100644
--- a/drivers/usb/misc/apple-mfi-fastcharge.c
+++ b/drivers/usb/misc/apple-mfi-fastcharge.c
@@ -178,7 +178,7 @@ static int mfi_fc_probe(struct usb_device *udev)
 	if (!battery_desc->name)
 		return -ENOMEM;
 
-	battery_desc->type = POWER_SUPPLY_TYPE_BATTERY;
+	battery_desc->type = POWER_SUPPLY_TYPE_USB;
 	battery_desc->properties = apple_mfi_fc_properties;
 	battery_desc->num_properties = ARRAY_SIZE(apple_mfi_fc_properties);
 	battery_desc->get_property = apple_mfi_fc_get_property;
-- 
2.56.1

