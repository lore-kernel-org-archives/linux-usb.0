Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798538959;
	b=3kxgl+Ue68H8FBFMI4lvlAUUndza7VVGP4yqbVJ5w4WXio3lwvBrettabzbK8++vVbXx
	 66p3O9E9sHrrf3cW0cagewJNwIaU+jQUdSs+a83XHZvEspgA4t0Kue50XTPCDui1I2mC8
	 ro7AfFYlTcJqhkC9usr/9Q9pRgeBSCQRo3VuvvdZ0GxV0yp4/7H2cGSJxAhdl+dzCf7J5
	 65QyYayvsJhCd8tqAdGOMSc+fSouATVuxeVbQYSVMU6O0Gazqx24zloXDwo0ghlH1fIa1
	 JVw8BYTJnnRppgeGTfd1VsP2HCRWLE+Sk3k1vBnalgzDD2qMw0RaSP6xiYgTnWQpsdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798538959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Ul3EG5RxAU33cc2CUXtyUPlu1rEk8xmUG9UursbpR1c=;
	b=kwaqSdTNhDVFmWJCH9Q1m+OQE5cNkED6eKJ6yXVcsXYBx+h8R/uMgWIR+zQymvv1dX6H
	 rP+NW4pvjkieXXZheCQztT40qhMKH6WsPscj/K9QSJ3a8K5zshGpntHIVaGhMv+BO1cuQ
	 ygqTEtCL9fakV6VSIFdqDC7tW6H8QyutCFBp7vwggjslbbliEKW4rdw3tPjM8cljfomKL
	 BJNH9fG3ET2K6hGO/3kzxJQrA88iXv8nvb/6uSbAsyiCKWNaFQjR91hKB02KzHg6XCkDG
	 0WAmIqh6JXro1xwK0nUqIrb+HSJeJttTVEvYI9HQGgpvVinL4fO90kOB8V05H0u0C4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUfpPmT6;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C97606A330
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 10:09:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07C97606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUfpPmT6
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bb81a06d39so2873763a91.2
        for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 02:09:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798538958; x=1799143758; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ul3EG5RxAU33cc2CUXtyUPlu1rEk8xmUG9UursbpR1c=;
        b=xUfpPmT64tRHEkYRidHvh/vYUWFp5SlxeEY9H8yBYqBRTZEIpTKoJRiA/tATtk0O5R
         IBbkpcrj7O5hPKCcd5TeAZSnccB5rHiceeJ2JYmIrJti8KhFcqJqtER18FIVeUQA4+st
         Qk76tlYiWnZExeAo648pJ0s0/Wm0fNCf55SXWzUQwaMW2LhBUUABUByDC8+0CtXES6WS
         PzQViyuEeZf7t6PaYx5ztl/N6Zx56x9dnNKanAVIkezoXXuznQwcrB5UF7E07Fh5frs2
         hRQIZxIs5MADvNaJAEeEjA5UHasyOs2zz6WV0Lwgw3zi5s72RMAoJb+eBLuPXUI4Zbbr
         FIAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798538958; x=1799143758;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ul3EG5RxAU33cc2CUXtyUPlu1rEk8xmUG9UursbpR1c=;
        b=XvdgF6Xny7cOL0LbxyMHwjBEXiwNTgh/anOoqqe2RSqvY+XNEYp8YTekbMolueTytv
         0IbDVlQGClK6Of7gSMJleN4sgtLh8RFOlcEbVr9aofg1xZgVgUxN1ScVfquIgtUylyXq
         O1CvmQK6bIPd5D663sv1Ogy1bgrV9ZT/EJNoinA/JQ5bynw+KZIfxHCB2BXGWkL2fiAE
         Xw9l+mgkOsJDnj0a9ZbHBrO0yXlZjjDJfZayCW5rDY7WElTUtQVPPrdojkb3WwuHZlFg
         fLUPYp4XSs+lZozNNjtyyZ4oyqd/EjL5iL28i1DM5rtqqeUdI4wNiDUbLRLtj+55zYj0
         UoKg==
X-Gm-Message-State: AB4q+uFUNwSacNimSk4tIgBq3LjwgBcY/FOWrmM+26+VZw3+J0Bn6onp
	QBgIm2ayBzJsD84ETjk/dneyxiPASt9RcORdKuaVsHf1LLtNqpLRYopw
X-Gm-Gg: AZFdTZeXQOjArqWZYRjRLAJfQAvwOSlmLzCLaJM21+yvm9rd/HqiidqLIjtmFIPXS5C
	bl6iLqAASnXLi+HhFiFYNdPZfos0qn8z326PLeIOB1oMcRz/jD0V42FAqBOiRQ/j8a4rHtjoKF2
	qxvxWeQfLDGZNGNA5097WRbGUKELor8T/eGxsR9UdF6hjPVUxC8yGoL5UPUnINYkEH5kD2cbvo9
	nEgRqYyBPC15dkVPLag3vxbRAJ1yfFuySIrPZdAzuExwaSPzRkMHxT6KVKrHdqDEvESBb5UrUAx
	G0YcwVlmYwTexZGM54OgxUCOtnuXgWVU8Ed/48yON/5zN5Uwtky9CSiblTBdohQ15f68mNQcog/
	ncKWbnx+u+M42p6L9bQ+x8iOnhJ1UrJRv5ykBtkH2HktmGX+3QoZtxKgme0AUbeYMN/iNBf6ntp
	jFWX1EMBR/a91h1uRT85ggu3+76Fz1Nr+YxQSpwXYeMB0ZmpsXnO2LxRIcg3jdn5Y2fEWlQavye
	3QPMzq9T9srOkICeGjHaI6WP44MF0j4IhIv33ZbRJbFKMuBEe3u92RRAc3vvs1Nws1q1kUdazRr
	Nyi9HebbMIceziL9hTwvR4X+VJPFbB52sJ1hOdmUa1VcUZMGVrJ5QiOG99N7fMbb
X-Received: by 2002:a17:90b:4cc4:b0:3b3:b92a:aff9 with SMTP id 98e67ed59e1d1-3bbbb8e29c7mr18017164a91.56.1798538958089;
        Tue, 29 Dec 2026 02:09:18 -0800 (PST)
Received: from dell (n220246052102.netvigator.com. [220.246.52.102])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm47756567a91.5.2026.12.29.02.09.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 02:09:17 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] usb: xhci: dbc: remove sysfs groups before stopping DbC
Date: Tue, 29 Dec 2026 18:09:07 +0800
Message-ID: <20261229100907.2935134-1-0xbeac@gmail.com>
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
dbc_poll_interval_ms_store() with enable_mutex so it only schedules
event_work while DbC is enabled.

Fixes: 534675942e90 ("xhci: dbc: refactor xhci_dbc_init()")
Fixes: de3edd47a18f ("xhci: dbc: Allow users to modify DbC poll interval via sysfs")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Found by code review; compile-tested with W=1 (not tested on physical xHCI DbC hardware).

 drivers/usb/host/xhci-dbgcap.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/host/xhci-dbgcap.c b/drivers/usb/host/xhci-dbgcap.c
index 60ab1cb..a54aedb 100644
--- a/drivers/usb/host/xhci-dbgcap.c
+++ b/drivers/usb/host/xhci-dbgcap.c
@@ -1484,9 +1484,11 @@ static ssize_t dbc_poll_interval_ms_store(struct device *dev,
 	xhci = hcd_to_xhci(dev_get_drvdata(dev));
 	dbc = xhci->dbc;
 
+	mutex_lock(&dbc->enable_mutex);
 	dbc->poll_interval = value;
-
-	mod_delayed_work(system_percpu_wq, &dbc->event_work, 0);
+	if (dbc->state != DS_DISABLED)
+		mod_delayed_work(system_percpu_wq, &dbc->event_work, 0);
+	mutex_unlock(&dbc->enable_mutex);
 
 	return size;
 }
@@ -1559,12 +1561,12 @@ void xhci_dbc_remove(struct xhci_dbc *dbc)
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

