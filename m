Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798823548;
	b=HWwObAMTLDIjXzSYx8bBVK4zixPQTJFfcr9B8+d8Vuih1tO93FbIUvN4Nvx4hoPlGeL2
	 +07XhfHoSk1l+16/SDkzdFK+IgJEWcG2NU3KqACDLsV+CekwwXXTFBRmCqY+S0B7NsUu4
	 9McgKaos2EP04ZrmuIQ0aKFGsNfkU+rYh0IoIVbaTXS1k0LGW+09U2321Yc8WLFMKINS2
	 /v2L9QvXw/w5cUoQFce+TiPByPYQz/xHA84KLYjKbToic/sQAuZYawnsuiCPC/CBLS3yd
	 S/kw7ipJvy7CWlRz4CJp3t5bCOaDSWhdOGSQ6DO05/xyfC4Cf5+835DJYDNpGSko5lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798823548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/YeYfX2jPGtxrlU7mtuLxtuzHwQ/0ODPehx2TydNFdY=;
	b=fOLMAIx8SueoLlnIDjmAJkc9fj5pH+LaXrK6oyXnMyi/XPyyHjUz8giTEalyc9nF8c4/
	 Xa2DyWZUgHeIaorHygx/fNnzBIhaQ5RPPKR9cuAlUErvcUZuy9O1GiGJ5X19K+VZ4ss5c
	 9Tmu2NK6VlFzo3bfDP6KyOiWFZOHWwBeHjyBRIrY7pRIUvNWAx1wNLmOOYF8qNP1Bl68j
	 Ml9XkvfYzPcXU7KsVLMJFY0CmyygCgfcWdVGoEeNnNFji4OfFC2/wEx1TNJopp7lBlCsf
	 tkrgiucFzEz48phRTRDrGHwEmmzEUa6vmltZYXyPilbH7CkXGRejdlGvudKM3WsuPQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GWbc0tgX;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B241E606A31F
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 17:12:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B241E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GWbc0tgX
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so3671761b3a.1
        for <linux-usb@vger.kernel.org>; Fri, 01 Jan 2027 09:12:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798823547; x=1799428347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/YeYfX2jPGtxrlU7mtuLxtuzHwQ/0ODPehx2TydNFdY=;
        b=GWbc0tgX1WHeH1ChuITmXBfiH9xwY0kJeUov5P7R3tIcNVMy4CkceM99S5y3Dm7iSy
         5VuuowHKhQsFeoajroO83dQncA9tkF9Lhmicv8/Pff/0q4myx9eS5kr7vLnkKJhCU22m
         NlCzkn89Rr+zqAoem0eJzFLOBdu6WoRZbE6+ZojsJG3eEgzHQ17qRK135wy+smzDELhw
         ThxU86J1EvO52dpFsP51mmDhFvYYIu7kn3Le3cr4bk4LUwgxExs3fGcRMnMEbROauSCf
         JGHg5yEJXbl6wD7uC73Bh4hTcbH6d5otqOHQJZe2cE4hSzDZshIZ4XG0C1k+2W0OF1vw
         WtDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798823547; x=1799428347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/YeYfX2jPGtxrlU7mtuLxtuzHwQ/0ODPehx2TydNFdY=;
        b=rWt1ijJrrKxZ5F0USgFXbB+iYZNSPLroLR6tniTlBu+UEb1evIRFFWE5zbqGuzQbZq
         I8zBLdqqy6yqpq91nFtQFoOsZ7QvZuHmA2XCGGLkLyfn7qO4qjcTufMNKqbRfSTLRZ4a
         ci/mec1WffpoSEUWwqEL99kblPCBzr8Ni47GdaCcOyy107Q+G611oX5haHNfpTL7GQlv
         cirg5g4HChdZkiuoCWJDO8gRKFR016KHgfq+FBIeqCmQIWFLt2wrW7QWtGVL2fgz/0RA
         L+oqK1TV05Jyrh8etrHPGa0tpb7dhi52bYqi+EEc9sodOBy8xQCmeIlPDyKrw9X67jPe
         bXQg==
X-Forwarded-Encrypted: i=1; AL+hErGOR78aEFIiGLaZEi293VQGAeuB779NjVq3gieRxzo8u2jiASpRThmEXOfqWgnI0dYqadClms7ncXg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAiI0k0V5sTgKcXlHtQdKFyovPBRnVybo/ZK18GPD9AJgnZddI
	S3hU0jsIXcH/C0L51rP8KsMbn6wxBRF05K2yV2AMqFgwURVEiwG1WhGW
X-Gm-Gg: AZFdTZdkZQif4xAJQtzNAIEYkutmvyVSUvq4/RdZJ+T7hGYts7ZKcEZlOjRT0Gx02Ln
	bYfnnHIZ2FcC9LFfevuIyZ+n7/PPnPRvqmSJUbdPmAS0msp6Eli5zAo5aj39kHf3IfG62GgNSVm
	nWrgAaS5TfodF7yFKMVEvcif5ZPYG7hJI47hbaU1n//hzHY42JKFDTZpv0rvCu0rSKmPCOAomdD
	bLgIcSfQb1tX78Rr7p7N5ItXZnAmi/xe/hdfWEpE2TvMjbgP1Ox4qIf7UPrYipO2lF39QYhEZ4/
	u3K3GcP64Rz2E9nDSknziifWIMLbXKU/jdXTmyF+fzPxrxlzm8THFb67SrFJcSuD7/qt9A9noGW
	qWDr8R2uvctEY1vcjuL4LFS7z8iWMcjJWLZsp2GjOZ6y808G7TdYsw9/U8IqdEw3krkDZAZT3Nr
	883fsXTvwpNQjMP7tlFGNeQJM89HOq/xtg2UvK4Kgd2YEwQnKXJGnPowNacRupqWsInWk6IG4rH
	7al+3A3DF2768HzyLLib06mhK+KBya+zLmRZYDapticA6f+Z17C3kNInZTU6HeJ5oMt4r0eIQNw
	1auRLv8cbGRf1+OukYIWphnqdVQP6Uvpz73xAEBPYR8sP4kMiuWFRQnOsgnU
X-Received: by 2002:a05:6a00:2d04:b0:8e1:8b:5138 with SMTP id d2e1a72fcca58-8f274c64eb4mr25664220b3a.13.1798823547044;
        Fri, 01 Jan 2027 09:12:27 -0800 (PST)
Received: from vineet-kernel.. ([27.7.107.200])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm28705190b3a.12.2027.01.01.09.12.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:12:26 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: gregkh@linuxfoundation.org
Cc: Vineet Thakran <vineet789thakran@gmail.com>,
	rafael@kernel.org,
	dakr@kernel.org,
	johan@kernel.org,
	sst@poczta.fm,
	driver-core@lists.linux.dev,
	linux-usb@vger.kernel.org,
	syzbot+cea0030a649d7f1f8039@syzkaller.appspotmail.com
Subject: [PATCH v4 1/2] driver core: pass flags to __device_attach() instead of a bool
Date: Fri,  1 Jan 2027 17:12:06 +0000
Message-ID: <20270101171207.1082417-2-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101171207.1082417-1-vineet789thakran@gmail.com>
References: <20270101171207.1082417-1-vineet789thakran@gmail.com>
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

__device_attach() takes a bool to say whether asynchronous probing is
allowed. Another condition is about to be added, and a second bool would
make the callers hard to read.

Replace the bool with a u32 flags argument and a DEVICE_ATTACH_ASYNC
flag. No functional change.

Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 drivers/base/dd.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/base/dd.c b/drivers/base/dd.c
index 06ebe7ee8b8f3..435b30f117a51 100644
--- a/drivers/base/dd.c
+++ b/drivers/base/dd.c
@@ -1099,7 +1099,9 @@ static void __device_attach_async_helper(void *_dev, async_cookie_t cookie)
 	put_device(dev);
 }
 
-static int __device_attach(struct device *dev, bool allow_async)
+#define DEVICE_ATTACH_ASYNC		BIT(0)
+
+static int __device_attach(struct device *dev, u32 flags)
 {
 	int ret = 0;
 	bool async = false;
@@ -1122,7 +1124,7 @@ static int __device_attach(struct device *dev, bool allow_async)
 	} else {
 		struct device_attach_data data = {
 			.dev = dev,
-			.check_async = allow_async,
+			.check_async = flags & DEVICE_ATTACH_ASYNC,
 			.want_async = false,
 		};
 
@@ -1131,7 +1133,7 @@ static int __device_attach(struct device *dev, bool allow_async)
 
 		ret = bus_for_each_drv(dev->bus, NULL, &data,
 					__device_attach_driver);
-		if (!ret && allow_async && data.have_async) {
+		if (!ret && (flags & DEVICE_ATTACH_ASYNC) && data.have_async) {
 			/*
 			 * If we could not find appropriate driver
 			 * synchronously and we are allowed to do
@@ -1175,7 +1177,7 @@ static int __device_attach(struct device *dev, bool allow_async)
  */
 int device_attach(struct device *dev)
 {
-	return __device_attach(dev, false);
+	return __device_attach(dev, 0);
 }
 EXPORT_SYMBOL_GPL(device_attach);
 
@@ -1188,9 +1190,9 @@ void device_initial_probe(struct device *dev)
 		return;
 
 	if (sp->drivers_autoprobe) {
-		ret = __device_attach(dev, true);
+		ret = __device_attach(dev, DEVICE_ATTACH_ASYNC);
 		if (ret == 2)
-			__device_attach(dev, false);
+			__device_attach(dev, 0);
 	}
 
 	subsys_put(sp);
-- 
2.43.0

