Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870550;
	b=zwRbduGuy1Djutq9nMkYMNU07M2ifOKxWKGrRw9HVugzuKboCrLg5GgEXJQ3IemcCM0Z
	 TuAQuSjAwcbNgQBrgVqBMSZjLB7GlWfw5DNM86OIIBnl/iP9m0EOtKZlD6V+zkLFTm8+z
	 wbh2PsZNoTVVgxywh5XeLZwCE+d0z+A1Td65++ApEoOqZFy2X16Zblleo4y3R+Mv3Etji
	 Omh3B9gjs1jGBNMoCT4Eq9t9ra/qz840zr/466Nc+N/X4NhgqbJgUvXw+82q2JtnjhTk6
	 4z62w7VheshtIflRieA8c56Z9Kd/nuf4lhOVfWtYaNStABJm3AH5YY9GEIHP5Tjq+yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FLakDwNaafsbO+VmH1Nf4vU3vt2gNUL4lKy43T+9BpQ=;
	b=asdoc7gZ5nbs7wOIalcCgFLWuKlCz0GUjnjKepXLpJx24epNrj7X8plaeLnHZBXKhwFE
	 cFG7eHPJBLI6V1mQINWoTloEi+Vbm2Bd2Og28AFOMHAfQ8ZJoeDI1S9u2cAuJM+NfBoB7
	 /OlvRoK7AvNitWzGIZqA+O7Ad7Gew+ZTX7Bpj3TWpSbFKMjZeejGymCbbKYyux7NryTRj
	 Q2NddhKuWg7DCUSzyBlJSsvMkRNI8/Gnm8x/ZhGzBLNkonIxUYLY4mRAjp3RnB2WJRQxP
	 e9N1UhxkO8EdPlVUaDW6lakxJ3T+YzvgpzsFYbwHshVfscsOCqZbjbT40DefVEU00Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tTjWJwSx;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB86606A33E
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 02:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAB86606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tTjWJwSx
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f1713db53aso2771335ad.1
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 18:42:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796870549; x=1797475349; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FLakDwNaafsbO+VmH1Nf4vU3vt2gNUL4lKy43T+9BpQ=;
        b=tTjWJwSxB9Yz8ccNJJlO+dv+gXb7/XV/xPaaFqjh+YjxLmCQ4tit40DOlW8P/Lfa0l
         umCTOANq/R7mB9S37jF45/B7fWw/Z+dNsemP858P/mGQZdoeV8R0PVc3xLoqNkByOYQ3
         x1/cScDmktDgtjOmxon2DuqnobEnwUWI+r71S/f17TIV6Yt02IA0vQ4anas6YFDEEDIT
         KP27eV52SOmPjikRzgABAKBIqQP7g9CDgcycmdZZnXeXnPh+lU9L5bvc8sFAPfbrCjfs
         N3T0r7E1RpHEiIETypjvDJ6agiuR+fUwk9/NGq88woOItUXSQxC5IWLXXLJ6jMWwsZ2Y
         ipJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796870549; x=1797475349;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FLakDwNaafsbO+VmH1Nf4vU3vt2gNUL4lKy43T+9BpQ=;
        b=psOb/8z3VSQZIR+PHsoc33RtOUgaUw+WDj+qjqXxRV4jchkusM7cg53IS8xgr+THyi
         iMT/hOR2Cz3RLJehFQEi9rRv/SK/HHB1XV7jd19kzLgMyyKrIgveyuNbpq/MWKlDM6Xv
         e4V4HvAs0Rbdcr9LwBSaDfQx+cn+wxY2O1+XoA4Y0o685RbB/HIF8saq5sowdPuXp/YC
         r+hraIzvJdlrvkIE0vHlZO35CO/b7oOyjsQaGbPsN7x+CSOKCOWG214jldQ79eW2+PBS
         GNU9Z3hNGvctU605BAbpukCnmWaIrLBjwNzY3DhqzlzEbjlj2tSbYLiMWIStLIgJ9HLO
         UN5w==
X-Gm-Message-State: AB4q+uFacCyjI1deHmZ9URXIAyGha64R1UA0Ewebg6DckOeUhZcVmK72
	NjHr90UwGFOo4UazWM3IfXyrBsYiD7kiuK+WjjsNGUoIRtt1qUjdNGkE
X-Gm-Gg: AZFdTZcNMJIxFYc6WivNjVMdnpRiDzy/qyMiAes1okhDOMapGrG5mHQk1Vf3YPwbbQi
	aVcw5dCKC2QeLFdCCxt0XtB3JntuSR9mMpZtlm91DvMqFbPvVsdIY23NcsBLgxLaLOhLXLr8Co+
	0F2UdtCmPZaTPOOZ6NcKZxVH55rnISVBpiF4zuirClUCRI5+x6XCw0sJtP/MEcLpEykhOkOVblR
	zFMwMOZBOGK9FpuzHy9rBbhG9Sldb27jBWqGev7pOloQHg9AwQX2AJum4mMntVkYkb1HkOum8uW
	x1fWcCyhRl/M5Mey8GHHbeNLE2qr6Y0UvYA8JsMeaslamysx90d5Rv3kWMaIiySrhMZaUNWjhfy
	XQm78zBxWeRktnSOsftzOjv+7qtRaM1Q96etCxRzK0KB4tqjAbmizQesvCmUIxU1pu7oLPiwCap
	pGs4TPZ1oPX9xO0x5AI88BSLiIJ5t7j3ggBdVGhg+ty8bLNV+J0SjQwfbSWLWZ5dLGsVX1SyRsa
	XXyiGpcLbueGPncmFwnhwDmNqqv91n8e06YeEJZusmNc1bkUFNKOcnYimV4PDd8AlWSNTn5OBH9
	2eq1F2Mg+YHDbKCi/zJ8M17uWBEJFr38zurluqWQ52DOJi37UsjsOUMf
X-Received: by 2002:a17:903:1aa7:b0:2f0:3cbf:743d with SMTP id d9443c01a7336-2f43a394158mr58418805ad.4.1796870548863;
        Wed, 09 Dec 2026 18:42:28 -0800 (PST)
Received: from [10.252.142.87] ([101.82.110.217])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331b65sm28295705ad.8.2026.12.09.18.42.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:42:28 -0800 (PST)
From: Anfernee Cao <anferneemelokc5@gmail.com>
To: Bin Liu <b-liu@ti.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org
Subject: [PATCH v2] usb: musb: fix double put of gadget device on setup failure
Date: Thu, 10 Dec 2026 10:42:24 +0800
Message-ID: <179687054485.37776.13566322963197580740@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit

musb_gadget_setup() calls usb_add_gadget_udc() and, when that fails,
calls device_unregister(&musb->g.dev).  But usb_add_gadget_udc() already
releases the gadget on failure: usb_add_gadget_udc_release() calls
usb_put_gadget(), i.e. put_device(&gadget->dev), in its error path.

The device model documents the same rule in the kerneldoc of
device_register() (drivers/base/core.c):

    NOTE: _Never_ directly free @dev after calling this function, even
    if it returned an error! Always use put_device() to give up the
    reference initialized in this function instead.

The extra device_unregister() therefore runs device_del() on a device
that was never added (or was already deleted) and drops the reference a
second time, causing a refcount underflow.

Drop the redundant cleanup and just return the error; the UDC core has
already released the gadget.

This issue was found by manual code inspection.

Fixes: 5ed01c640027 ("usb: musb: gadget: let udc-core manage gadget-dev")
Cc: stable@vger.kernel.org # v3.10+
Signed-off-by: Anfernee Cao <anferneemelokc5@gmail.com>
---

v2:
- Correct the Fixes tag to 5ed01c640027: the gadget-dev handover to
  udc-core happened there, not in the 2020 API refactor, and adjust
  the stable range accordingly.  No code changes.
- v1: https://lore.kernel.org/linux-usb/179680992703.41268.11312580698118089966@gmail.com/

 drivers/usb/musb/musb_gadget.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/usb/musb/musb_gadget.c b/drivers/usb/musb/musb_gadget.c
index 016d3f3fc1e0..4bc4270088bc 100644
--- a/drivers/usb/musb/musb_gadget.c
+++ b/drivers/usb/musb/musb_gadget.c
@@ -1794,13 +1794,9 @@ int musb_gadget_setup(struct musb *musb)
 
 	status = usb_add_gadget_udc(musb->controller, &musb->g);
 	if (status)
-		goto err;
+		return status;
 
 	return 0;
-err:
-	musb->g.dev.parent = NULL;
-	device_unregister(&musb->g.dev);
-	return status;
 }
 
 void musb_gadget_cleanup(struct musb *musb)
-- 
2.54.0.windows.1

