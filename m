Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221554;
	b=ykvp5TXEkGGzU3nae1DxXUkl4dV+XSP2OTRrbuJXKcTqPzxLCbcNOv6nppODBZehtwLj
	 jp3tllKOU7PuV226tpraWd3333+pYmlLdTwt3YvpKEHx66Wt7dZcKV/ppXBa0RdAOOYY2
	 gYD1nhFV2rUvteGeV8ujUglh7DQaEeCQn1Z9WsqyzI9ALUfanV01/0ZrDcm1qtGyPNVQO
	 svKZ/sfiCZYwXUDL8ZHGKkCqVJDWxmjWXdyVhUtxHQ7wOZ51DCvCsZ9HzHn8tv+Y6DYdH
	 ihjVygsuNxD7Zd09qjxvaTAbNfC6HEFXVGEn1BJUhM8JaIE0K5o1cvq5XMI73aMuhQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=A3TuOoJSdczOifez1hhHSlkQLcpE02tKP1S1CDp/wTo=;
	b=Lb9NW0pURTn11SSfvVtwD5y2Q8NPM4UcuxMbiZyRuScY00WZSVlqBD1XkWQAm9XRrWwY
	 RoATycZtWr3TFyFf6iltofbULxHppJJJUd8nF30ejYLpEKqlt8VTC1pduyLwohaSE/pq3
	 84CqNQjgILCtThzvqGmz1+Fe83UrleHIXzloeQw2tUk0TWWeNvTWY/+IkrFlrJvmeAVD4
	 wRKOb0RQAiD5AIurrattgAo0HsWD32NIkitSOj2iu1R0FscIgxFYaq990ZLwOrc/ei2j9
	 YdDXLCdfhCAu1zIFFJ7RITi7G1VjekIl1Is5EABTJV/+mwLhEyGtgRj4mQYEtLbZdHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vw13pwjr;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD17C606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 17:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD17C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vw13pwjr
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3bb70e0be6fso2260420a91.2
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 09:59:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798221553; x=1798826353; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A3TuOoJSdczOifez1hhHSlkQLcpE02tKP1S1CDp/wTo=;
        b=vw13pwjr0/hqo72VJFLcSnYM7beeLoHq+6+QEJBH0ktPNZ4ajI1ZB2Z6mSoRjyKO7O
         TjhqjwMXn3iMSwzxkhID7IHF1rUJJZ0vNBdGqbo482gedcryXHHSAYYM9wqRGilmGYn4
         O8BAuRon2TKMH53DlzA7+P3dYnURRhRTIBzcCWdMSga52gQjdoDACQY4nDlEz2lufafF
         NZWKF91tmmqCPpdZPxZpDdmwzJuLwwnyCl3KjqxmKFvzbTc7qgrvc9pdL2PqirsfZv7I
         NtwXfsrdCYJchTFD8PX+IANzcc1J+dDdAPUUoe462HSYZiXobAztyJ0X8VwxPTCpp7Bh
         djTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798221553; x=1798826353;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A3TuOoJSdczOifez1hhHSlkQLcpE02tKP1S1CDp/wTo=;
        b=qvQAFZxUvzz2YnKPHVlCthqpO6YI/uhwhY8HJxceu/msmf0k2Y4tcf1zzVx/BoTt8o
         DqpdQy9SYPuAQh4p6jK1vbwO4URIpd5Ix0EnZswSZXL/ULVNukV8tqofYR1yTcwOfCGy
         2Xyeb3sgpyMFO5L0rchicTkVjdNwYkvUy+8gsIZPgTUO3k7+oFvHgxLI3h+GDFFzM0/m
         ZyY1qmCVOkwAgIdfup42ZP7/II0tM+447Uow6+lNXUHx+Dd/CiyLW1ZcZb2Zotzod7Xb
         ns69QtHi95D1PxmblSdSbWPMAp4DlyYmcQ0yG80kjXMzltw9uiHSEp2LCpAtaQWxN06h
         ndNg==
X-Gm-Message-State: AB4q+uFemqbhf/TJbsfujLW1fbz91vRnqpO6PxDiXkffBjgXXW1x84ds
	DSuN+E+Y1nfNIMKMxhdCRjetFZhOvaLq4SwUcvTP4P/tdxvwcbJfuD6VDqXE
X-Gm-Gg: AZFdTZevL2v8nKV8zsrlSru14oZZoXkhTDIM20rrqvPaDPKmQ4YiMOxSmKdoXgYTjtn
	jCnuAfs5f7Cdsffihx9N0C/5LYkbEYNkdIdYReLfFNFx1nEkaBgxgFoO0coluANAvD25bmDeld5
	eLloVZT/4sywQCD66zyEuPxtY1g0M2odMZueNRe0vooRp7vIDFeJ5UqElo6oRsHWUm4UF28U324
	QYVjTI9q47BrosOxswtzO8AavoZB6oA9KDGLp9dhBNHlLihPFXgugvUP1gxB+Cq2e+j3GYpCL82
	S2PpgJEWlFNf4R165D5j1wpvMjsw4FLjOJb/BxunBnt8Fnrn3gesvDEM19x8zHNZtkFVHrSrjSR
	hqLdiz8yiwzp/8mvySdddaT7L3LE+ZVLBbdChpW65E38oVr+t1hy5YmPMHb2zQhWOYmfZiDj36S
	98c9tf+DvziwLObH9dMUTIPtkc09DXP7bQQ0ZitvjebPPdRapkue9GzjVi68ld6U157ArVr7Qmu
	UCKhG1uWz1EzvKjCOnTeKJpR9JqocoFqAP7EtVe1qfMD7k17UJGgD/Vg8Ey/fWMxdJ6Q3Xbhui0
	bhGS8xPLREwFh2TLWc5Kji7egBpa6xALWdvHfdyGYDj+jAgumD193PvqPEY82YRXZOtHCh0y28P
	XTj1F1NwMbqsq+fU5drncegDTD1shlQ==
X-Received: by 2002:a17:90b:570e:b0:3bb:9909:b837 with SMTP id 98e67ed59e1d1-3bbbb7c6c97mr10112608a91.40.1798221553169;
        Fri, 25 Dec 2026 09:59:13 -0800 (PST)
Received: from [127.0.0.1] (ec2-18-236-98-174.us-west-2.compute.amazonaws.com. [18.236.98.174])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm28840871a91.1.2026.12.25.09.59.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:59:12 -0800 (PST)
From: Ibrahim Zain <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] usb: gadget: f_tcm: detach the tpg before freeing it on rmdir
Date: Fri, 25 Dec 2026 19:59:12 +0200
Message-ID: <1798221552.1609-1-zeroxjacks@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

usbg_drop_tpg() frees the usbg_tpg without going through
fabric_enable_tpg(), so a gadget that is still bound keeps dereferencing
fu->tpg after the object is gone: usbg_bot_setup(), bot_submit_command(),
usbg_submit_command() and usbg_submit_cmd() all read it from the bound
function, and the host can reach them at any point after the tpg is
dropped.  Detach the gadget first when the tpg is still connected, which
unregisters it the same way the enable=0 path already does.

Fixes: c52661d60f63 ("usb-gadget: Initial merge of target module for UASP + BOT")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zain <zeroxjacks@gmail.com>
---
KASAN on the unpatched 7.4.0 tree:

  BUG: KASAN: slab-use-after-free in tcm_setup+0x247/0x5f0
  Read of size 4 at addr ff11000003b66460 by task swapper/0/0
  Call Trace:
   kasan_report+0xaf/0xe0
   tcm_setup+0x247/0x5f0
   composite_setup+0xdcf/0x7770
   configfs_composite_setup+0xce/0x130
   dummy_timer+0xfef/0x2c10
  Allocated by task 1:
   usbg_make_tpg+0x1b0/0x460
  Freed by task 1:
   kfree+0x1a9/0x380
   config_item_cleanup+0xe0/0x1d0
   configfs_rmdir+0x407/0x8d0

Reproduced on Linux 7.4.0 with KASAN and dummy_hcd: create the tpg,
write the nexus, enable, bind the UDC so the host enumerates and
usb-storage binds, rmdir the tpg, then rebind usb-storage so it sends a
fresh GET_MAX_LUN.  tcm_setup+0x247 is the atomic_read() of
fu->tpg->tpg_port_count in usbg_bot_setup().
The same sequence on the same tree with this hunk applied produces no
KASAN report.

diff --git a/drivers/usb/gadget/function/f_tcm.c b/drivers/usb/gadget/function/f_tcm.c
index 3af2841..bc9d4ef 100644
--- a/drivers/usb/gadget/function/f_tcm.c
+++ b/drivers/usb/gadget/function/f_tcm.c
@@ -1748,6 +1748,7 @@ static struct se_portal_group *usbg_make_tpg(struct se_wwn *wwn,
 }
 
 static int tcm_usbg_drop_nexus(struct usbg_tpg *);
+static void usbg_detach(struct usbg_tpg *);
 
 static void usbg_drop_tpg(struct se_portal_group *se_tpg)
 {
@@ -1756,6 +1757,16 @@ static void usbg_drop_tpg(struct se_portal_group *se_tpg)
 	unsigned i;
 	struct f_tcm_opts *opts;
 
+	/*
+	 * Dropping an enabled tpg never goes through fabric_enable_tpg(), so
+	 * the gadget may still be bound here and the function's command paths
+	 * keep dereferencing fu->tpg after this function frees it.  Detach
+	 * first: tcm_unregister_callback() unregisters the gadget, which is
+	 * what the enable=0 path already does.
+	 */
+	if (tpg->gadget_connect)
+		usbg_detach(tpg);
+
 	tcm_usbg_drop_nexus(tpg);
 	core_tpg_deregister(se_tpg);
 	destroy_workqueue(tpg->workqueue);

