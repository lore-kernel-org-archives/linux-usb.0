Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376093;
	b=U3e9+/xnj93JBF3LVozAu8SPwCgsFJS25XmPHxOR+N1yrsUT1T+JGp9otbdVVIgijFe2
	 U5OQ7o6DjHdWbdMQJ1VpIqSihkvoouLpxe6Dq6GRaXH9a+CmJyKw2xk6Sz9bmoDysBuik
	 EQuQ/Ex6x2rBne4Ra+fWjoRRHQdUtLXs1GW2ql3GSiCHEacP87Y5SsjYogCTUqf2Mp+g/
	 omU5as+4xPPBokwvpdkUP+Od6ft6nA5IMjEY8nwxr9VwaWI1L7zwuzoy1EykWpVZP7EmL
	 940Nk1c3I91KvFBQR2h5ue1EgyvJzD1vV5edZDywc4Q7zWUEe82QZrvNM9PNTrvQVBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=FmPmpfwehpb2j42xRuldC4EoYP32YDufqhGZrHJ7hrQ=;
	b=hA8GJJ2/9TMpeL/134PvEb/D4BJR3+e35qVj+8dk1y+woYJalZyI241QNwIJWwi05aep
	 zdOgd4G+rStonJb0EpvbB2Mb3JHWDxuh84cklQy11XnkcyqY1Nd9Qyr8ib0YMZrDbYkUF
	 S3sHIWZQjZgy42+mZt0QZh3mhgu7gfnYGklpLkl6kYiWdTc9+IH6p6nsPRm1+OVQ5thIU
	 Z/SVbz+VjkzNIdWAmoOFK+pgqxm7BTJ0dAHjplsT4YdnwPTXnW8lzxdNHYVLMidWxME+E
	 gwaQf9xdqUUrdJ8YoVUYQOlmN41VOJ/mA5/4h0R0Qg6/MBFFlf/roHUad0L51zgj2hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kyletso.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WJklZNA6;
	arc=none smtp.remote-ip=209.85.210.197
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9CDA606A688
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 09:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9CDA606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kyletso.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WJklZNA6
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8a079256596so589236b3a.0
        for <linux-usb@vger.kernel.org>; Fri, 04 Dec 2026 01:21:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796376092; x=1796980892; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FmPmpfwehpb2j42xRuldC4EoYP32YDufqhGZrHJ7hrQ=;
        b=WJklZNA6B1X3Oen8/wPXtoQ1f55syPr76obiV8q272eYolm5F5Ahu/2f8XUujtDcUz
         0LzcRgqQzaCYLf+qUWS8j7yvRDIrEpUf8pAkPToG0PgStwSx7Hj0ItGFqx5oexT/IjjP
         Pheq8MOo6XVQhMTDa9ZY3FXkZyzlXsXR7xfC8arY7dVcJULH0Emzu4xrCq456eHMuMZV
         ajT1b4AWjBxI8Q2lm2EBLv/1/6DwCr7qBV2rPNTuc0ZxqIDLdueAzzAaUw5+0sfXGpdM
         KL5CskrEnQ2DmFByU63RAAciPgfAU9ULcvhX4rOFP0cKoLs5obkgTUIO4u0i8HqYLz+O
         HqoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376092; x=1796980892;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FmPmpfwehpb2j42xRuldC4EoYP32YDufqhGZrHJ7hrQ=;
        b=oPbp6QabOXh/hxQacyrPXBVp3OggT3L0YM4lTTQ8EF5/dUQh0hNQTF9XoqzVFeH5a+
         O8xh/biK6UmNXg9Z7SlAogk+bP6zDIvPUHIX3QnWyY7L8aO0/RgLFRhs4OsyGsoRoimd
         lXwlte0MTun7L+6246KKKJq+zxQjzMBM7cpWI8AEWM4GRQvJxEJhvUsAlD9zuHBCkNQC
         5c3crcB/pHVm7gCbJMBdBJbyiqcOFm4bqvfUDODf2sAX6jtpT+8hfZhMbOzaRPaENFXx
         JIWj/VhBoQTs6lddNsSgjB2RAIzPSVveaXNScVQah8lPoYivHxJ6k3TczwgNhhTG1k96
         XzYw==
X-Gm-Message-State: APuU4Z8uAiAK31uEzVTVhWCbi5GhzLT6Uq+2lHAjJQ403fkqpi/O0u2x
	oVYPeN5KUIFA+F5laLKVkfv+TGfFBq5irWPrFT/qRE6KRNjqvpakBwvHfCE2Vb7li7Rj865nN3/
	EP1ui+G+VQg==
X-Received: from pfbfr15.prod.google.com ([2002:a05:6a00:810f:b0:8c5:614:d2c8])
 (user=kyletso job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a00:f0b:b0:88b:9eca:951a
 with SMTP id d2e1a72fcca58-8de2a69aa3dmr1397617b3a.1.1796376091840; Fri, 04
 Dec 2026 01:21:31 -0800 (PST)
Date: Fri,  4 Dec 2026 09:21:29 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204092129.3276973-1-kyletso@google.com>
Subject: [PATCH v2] usb: typec: tcpm: Fix out-of-bounds read of the pds and
 pd_list arrays
From: Kyle Tso <kyletso@google.com>
To: gregkh@linuxfoundation.org, heikki.krogerus@linux.intel.com, 
	badhri@google.com
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Kyle Tso <kyletso@google.com>
Content-Type: text/plain; charset="UTF-8"

select_usb_power_delivery_show() iterates through port->pds (via the
pd_get() callback) and tcpm_find_pd_data() iterates through
port->pd_list until they find a NULL entry. However, tcpm_fw_get_caps()
allocates only port->pd_count entries for each array, and
tcpm_port_register_pd() fills all of them. Without a NULL terminator,
both loops read and dereference one entry past the end:

  Unable to handle kernel paging request at virtual address
  adacafaea9a8ac1a
  Internal error: Oops: 0000000096000004 [#1] PREEMPT SMP
  pc : select_usb_power_delivery_show+0xa4/0x110
  lr : select_usb_power_delivery_show+0x90/0x110
  Call trace:
   select_usb_power_delivery_show+0xa4/0x110
   dev_attr_show+0x38/0x74
   sysfs_kf_seq_show+0xb4/0x130
   kernfs_seq_show+0x44/0x54
   seq_read_iter+0x158/0x4ec
   kernfs_fop_read_iter+0x68/0x1bc
   vfs_read+0x230/0x2c0
   ksys_read+0x78/0xe8
   __arm64_sys_read+0x1c/0x2c
   invoke_syscall+0x58/0x118
   el0_svc_common+0xb4/0xf4
   do_el0_svc+0x24/0x80
   el0_svc+0x2c/0x90
   el0t_64_sync_handler+0x68/0xb4
   el0t_64_sync+0x1a4/0x1a8

Allocate one extra, zeroed entry for both arrays so that they are
always NULL-terminated.

Fixes: cd099cde4ed2 ("usb: typec: tcpm: Support multiple capabilities")
Cc: stable@vger.kernel.org
Reviewed-by: Badhri Jagan Sridharan <badhri@google.com>
Acked-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Signed-off-by: Kyle Tso <kyletso@google.com>
---
Changes in v2:
- Rebase onto usb-testing (commit 4dd10fbbeb9c converted devm_kcalloc()
  to devm_kzalloc_objs()).
- Collect Acked-by from Heikki Krogerus.

Tooling note (Documentation/process/generated-content.rst):
An LLM assisted with rebasing the patch onto usb-testing and preparing
the v2 submission. Build-verified drivers/usb/typec/tcpm/tcpm.o with
ARCH=arm64 LLVM=1 W=1 (both CONFIG_PM=y with C=1 sparse and CONFIG_PM=n).

v1: https://lore.kernel.org/r/20261013081549.2375441-1-kyletso@google.com

 drivers/usb/typec/tcpm/tcpm.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/tcpm/tcpm.c b/drivers/usb/typec/tcpm/tcpm.c
index b95946d42162..4bbc833de19b 100644
--- a/drivers/usb/typec/tcpm/tcpm.c
+++ b/drivers/usb/typec/tcpm/tcpm.c
@@ -8424,15 +8424,22 @@ static int tcpm_fw_get_caps(struct tcpm_port *port, struct fwnode_handle *fwnode
 		}
 	}
 
+	/*
+	 * Allocate one extra entry for each array to keep them NULL-terminated.
+	 * select_usb_power_delivery_show() iterates through port->pds (via the
+	 * pd_get callback) until it finds a NULL entry. Similarly,
+	 * tcpm_find_pd_data() iterates through port->pd_list until it finds a
+	 * NULL entry.
+	 */
 	port->pds = devm_kzalloc_objs(port->dev, struct usb_power_delivery *,
-				      port->pd_count);
+				      port->pd_count + 1);
 	if (!port->pds) {
 		ret = -ENOMEM;
 		goto put_capabilities;
 	}
 
 	port->pd_list = devm_kzalloc_objs(port->dev, struct pd_data *,
-					  port->pd_count);
+					  port->pd_count + 1);
 	if (!port->pd_list) {
 		ret = -ENOMEM;
 		goto put_capabilities;

base-commit: 7018748a0ac67b08688dee4b26d226952346d38e
-- 
2.56.1.915.g69d5ec7298-goog

