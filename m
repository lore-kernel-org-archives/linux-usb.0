Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613053;
	b=3H4UVRjisVnbYMMfolAollFpF1d03pUClBEa53w287KoovNksBmWGdqvHiCPWFW/5j+u
	 eqKhMJRBsKPPMA3+eJpHGFgPg2zHDlblsNV6sJyAsLrZNESSigvQ2bkMaFDteFjB/VyWB
	 rAF/GLU6uW+u//rxSpFJiL0j7iAvm6br5jG/NfTqJKo/HyD22K6GqYKEEuqF8SDvGl3Vi
	 g0GdFnMs5QZp1Po8myisqLIZ1/WADumAL1ctbnN+8GgsM//dYjk1uq40+aXzPEOxThvAC
	 fo0SDG5tl/r3J9ysdbppnAomDcHn08KsPbTSZruFwDBglBG9HC3jYgVDNTWmjPmKLdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=osQ/r9TUanQtdlknT6CUHTA5ctRBZ57QhvenVVG9jb8=;
	b=R3c7UM926uea0k4AsbTg42SQjz6xzOz3UO1f6mvRDBkxB2aP35q3jfuCv5uemMFyGmEu
	 f1dtuq1HC/UcB+jK45ZP3AyUROBNPPJHaQVI/pa5KixddRZqAUsETmvk7Mc3N+j4W6Quf
	 J2J2kDVNMAYWhoaWEWROTPfNCGLbqsC3a5fIcLd3/+ytTz90dfNGb00wxp5Y0IW0X++//
	 PCAEbc2WDJMYi3StJbSXN3P0RgD+CIBVeJPFB8TbTIj/zMdnfrAwWqtyy7U3PONaDVB7Q
	 xa2vzkLw9O/BzceVx9OQtr51ksmjZhJfIoCZcwQZP/n9mEkrlarfSA8bg3bTspe/b+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kdJCKRTv;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61A02606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 06:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61A02606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kdJCKRTv
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f5a03b2257so42371065ad.2
        for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 22:44:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798613053; x=1799217853; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=osQ/r9TUanQtdlknT6CUHTA5ctRBZ57QhvenVVG9jb8=;
        b=kdJCKRTv7qez4zehk0OHUEF1evkIZxeIe9E0S7hAz01KwtiBPwVBVcG9Ty7MCmg8+U
         jPPsvKgrmKHQMNDpa/LKaMM2YDQFi7z0+HKB9JgMHcyaDWNiAs8zIFR7LRYV8quzMV25
         R2iUResOLRYERP7WwE+Jr3/m+V0Sjn+MEp/Fm5PT+L72nnF2DiQH3Y5cBflhzHfTTuGq
         xhPBVwI2b1l2GoqiAORpvfYfhAsu8ZQLwqG9LY3/uMHkq4zHC31Nv+iAtjMP7bg98Q0i
         341WfFvYwjD098T6UrCjaeAVZgKBVBdwTZkCuZB1ZMpwXCGPPV4jnjMvdVNZeF7dmKWf
         rztA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613053; x=1799217853;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=osQ/r9TUanQtdlknT6CUHTA5ctRBZ57QhvenVVG9jb8=;
        b=kQN3XjFvlOUr422Q7QrYs8ZIWiaOAEaawXsmcQ+bw94tutaYL3teymLDKpsJyAffzZ
         H1uDe1PuLSR75A592wtrxwHuxWRf9HhOfw7FJelBG1VhKKXH5Z8diaImrE1/wDfvwQ0o
         SV7foqhk3C+mH2mr5nSggZNRn1aX62sNtYkNcn5wz+6D7V3yAxXMjh2pa+dr4rycxODf
         inLahEjukHF1OYmkISs7d9sUpS97KRUKy751sNXJT1sv3Is8RhRUGOiSVKDkh/a5dJCy
         2S5nO3ejFDrZMoSRyRY2fx6im7HmHLMtUHlHsbrpxtnRwZqvgwUCFdkj5ozrQhd8AB2s
         4JMA==
X-Gm-Message-State: AB4q+uGrJOi3iQbtD3mKpdtK/m8sEQhFWtXflN/d8uXm7LitvaXMH5TP
	4/ZsMPvNz0zlHyF5YqCEgAr/UC3tUFUMqr9ds41aTtZbjd8rBH55PPn5
X-Gm-Gg: AZFdTZfgD7MXt/h1DEmjHFQusjk5oIMgE82lyA25cuCu0TFRzHJWq2Wx8xP531RVCU7
	K6XSdgzsflB7yCR3YZp9FGYFIZ6xTqddWb1Zuw4Gk6UwQQmLkQjLTJ9UtYVmoBf0iZ0dnWbSk01
	vTHKcfOyidhfE+zSkBVlWzfeY0xOm7mXB7iprW2n2mI/OgH2tVX2xiFh+YU/vpmClbzdn6vAAUV
	yZXFTQzy58BQSNSuNq9thIWELF7lqMFI9YTjq/PxdKMIy0fhTU7UAVItWn/xHx3xSZNlWL+/VTe
	N6SFLN4su1+/t8EkhE5XGUmbgnXcAGeFrBPFOmsBLYHAfMQukDSciGqeivVBQZTift1vbxiHiYb
	Lp67Rl1wc2863KRbUDENv9IiaFwS4H7jMOaVBFFcsm7O1r+1IFN1nuOmLaGhqg9MKE/YlrB1JIq
	17beGkMaCLXs7W5Ng6jg6x/XG7WB1zJXCS4Q5Ri94YLAlt12KzqxgpPjryZcrW1k/sv3GxZm0ym
	HwhYfQgm/A0ux9URZXjQgj9fvmYw6Y18J6j4L0cCBxfHACiXVy2CbfuD0Mt22wYLK8scXu1ZoUj
	Qxr6M5DNFEGtGGbjorB7TjhYT76aX5bjW2k=
X-Received: by 2002:a17:902:ec8c:b0:2f7:51e0:7c78 with SMTP id d9443c01a7336-2f772372c65mr226149695ad.33.1798613052752;
        Tue, 29 Dec 2026 22:44:12 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f74e12be35sm185340095ad.68.2026.12.29.22.44.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:44:12 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] usb: xhci: dbc: remove sysfs groups before stopping DbC
Date: Wed, 30 Dec 2026 14:44:07 +0800
Message-ID: <20261230064407.1395592-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

xhci_dbc_remove() stops DbC and drops dbc->enable_mutex before removing
the sysfs attribute groups.  A concurrent write to the "dbc" sysfs file
can acquire enable_mutex and call xhci_dbc_start() before
sysfs_remove_groups() runs, re-enabling hardware and re-queuing
dbc->event_work right before kfree(dbc).

In addition, dbc_poll_interval_ms_store() modifies dbc->poll_interval and
unconditionally schedules dbc->event_work without holding enable_mutex or
checking dbc->state.  When DbC is already in DS_DISABLED, xhci_dbc_stop()
returns early without cancelling event_work, leaving the work item active
across kfree(dbc).

Remove dbc_dev_groups before acquiring enable_mutex and calling
xhci_dbc_stop() in xhci_dbc_remove(), and serialize
dbc_poll_interval_ms_store() with enable_mutex while checking dbc->state
under dbc->lock so it only schedules event_work while DbC is enabled.

Fixes: 534675942e90 ("xhci: dbc: refactor xhci_dbc_init()")
Fixes: de3edd47a18f ("xhci: dbc: Allow users to modify DbC poll interval via sysfs")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Read dbc->state under dbc->lock in dbc_poll_interval_ms_store() to
  avoid an unmarked data race with xhci_dbc_set_state().
- v1: https://lore.kernel.org/r/20261229100907.2935134-1-0xbeac@gmail.com

Notes:
  Found by code review; compile-tested with W=1 (not tested on physical
  xHCI DbC hardware).

 drivers/usb/host/xhci-dbgcap.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/host/xhci-dbgcap.c b/drivers/usb/host/xhci-dbgcap.c
index 60ab1cb..878e2fc 100644
--- a/drivers/usb/host/xhci-dbgcap.c
+++ b/drivers/usb/host/xhci-dbgcap.c
@@ -1474,6 +1474,8 @@ static ssize_t dbc_poll_interval_ms_store(struct device *dev,
 {
 	struct xhci_dbc *dbc;
 	struct xhci_hcd *xhci;
+	unsigned long flags;
+	bool enabled;
 	u32 value;
 	int ret;
 
@@ -1484,9 +1486,16 @@ static ssize_t dbc_poll_interval_ms_store(struct device *dev,
 	xhci = hcd_to_xhci(dev_get_drvdata(dev));
 	dbc = xhci->dbc;
 
+	mutex_lock(&dbc->enable_mutex);
 	dbc->poll_interval = value;
 
-	mod_delayed_work(system_percpu_wq, &dbc->event_work, 0);
+	spin_lock_irqsave(&dbc->lock, flags);
+	enabled = dbc->state != DS_DISABLED;
+	spin_unlock_irqrestore(&dbc->lock, flags);
+
+	if (enabled)
+		mod_delayed_work(system_percpu_wq, &dbc->event_work, 0);
+	mutex_unlock(&dbc->enable_mutex);
 
 	return size;
 }
@@ -1559,12 +1568,12 @@ void xhci_dbc_remove(struct xhci_dbc *dbc)
 {
 	if (!dbc)
 		return;
+	/* remove sysfs files before stopping so callbacks cannot restart DbC */
+	sysfs_remove_groups(&dbc->dev->kobj, dbc_dev_groups);
 	/* stop hw, stop wq and call dbc->ops->stop() */
 	mutex_lock(&dbc->enable_mutex);
 	xhci_dbc_stop(dbc);
 	mutex_unlock(&dbc->enable_mutex);
-	/* remove sysfs files */
-	sysfs_remove_groups(&dbc->dev->kobj, dbc_dev_groups);
 
 	kfree(dbc);
 }
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

