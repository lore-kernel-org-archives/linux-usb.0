Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749063;
	b=Y034MFkiMbsW1iSo7X2y/ow2Jb0Kz7BHNLSGZnyIsJTNoC5vefBZc0Y74697dE6RfKNV
	 BthFi6YNh0dxajHjI2vq0rrNemetwhOEnY2h2HBcKr0/bfdz1qHBUjBs5KsubqKKoiJCf
	 FnE7naPSeq6wF904tCLgxQ6Sk2bMWP/yYZ4sGxz6DLg0VLFO4rnm+7XVC+0WqM2+Sp37Y
	 kmpVDLQkZOu3nX8UYOwGxJYh03aRksGyQTO67HNifeNpTQmALZMOWjgC3A3auHRKM3a4m
	 8PvNqJfTAY8/jUD+9p6UAIbBFut5o3DtEc9jLqadifTGfNr1D+ZiLO8V9jPUgJTm4fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xZYu95b/fcsA9XOEPgiC/jgaaQLSozVhCNi+HVZFoPc=;
	b=bAd/cmpKWzILNouSCebbOw88d7+fSLWecNXnCEgxmUEiwf0V1C4ESJ++6vG27k7Ko58I
	 JHQVq6ZsV7zt/gfeds63gOt+YzX0Tdgl4A0yDVdf+xbxExk9FSxLGhXepFPhTIMeUZ1zG
	 rS5hVa0GKn4xDpf3KuxCImByRod9jaHm900pw7zvi7dCOUAYIIsSPzFD5cMpsxzoVW+zy
	 zyOQUl9/Ps/nM3cvsxdo5cCjaFYlJjrYwBOqkFckSvIaDbq/qZfHYiqHTZ5ktLDrf/HnF
	 +KCxCHQj8nbv7eemU/DysL9A9vF9FHLQm0E4IhyEIMPwI/Q/ALau0OqQXpV/wXsFbgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oSn09IWV;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 182C2606A31F
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 20:31:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 182C2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oSn09IWV
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a3a7cb097so15639875eec.0
        for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 12:31:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749061; x=1799353861; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xZYu95b/fcsA9XOEPgiC/jgaaQLSozVhCNi+HVZFoPc=;
        b=oSn09IWVYlQYsqJmIeEKTgNrl7SlYhkOjawm7bO3BCqCOWPACc+b14S68t/2OqfGMN
         3t5bhjSjNpoE3y3hHbX7XQGM7wi02GPodFmbucDoiStR46cIgYxE2BcYup56lgp7blpE
         e+D1A0fhJ3N+8CzZbwjNbZeVvIu+4XN7l4W56P6BU/En8FcQ8UNR/gZi4uO0L+o2NFtj
         8520noNbzs1A2BatUIyAs7cr0a4I65seWar0NW73zfAowqa1t/1e7hu/4SOuef7YxCku
         HlhrmBSyljQLiUkidm5OqZitMrpbDfsDTXozPx8xIEIzEicYwjU8TGLpCrMY+38SeLoo
         OU7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749061; x=1799353861;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xZYu95b/fcsA9XOEPgiC/jgaaQLSozVhCNi+HVZFoPc=;
        b=mwY4DyzN2kTnl7ViR7Z1xLF7EYdl9kEJEgV5q51HDU0aCR7HCNHrrB99dOnpb/VGjB
         26kS94AfMURhNWHR0H04BfoK0rp5Himv3QtTkOugZ3H6vp6eZ6D22MIi/6NoJvJmYDTH
         D8r7NC+KIl9PbWP/eZuactgMPUyFKO6guX6oIsLm9WhRMT7Y+CQN1v6DtD1pTbb/h23g
         CGubMf6rPSSY6xTWEEHO29lRsfbY9kqToFovHX9A6jSG2fFSHpeEnIEC7+8hSLgAjPSy
         QWWlxCqsgP/o0X2nR7MsDxaI1MyWh5TwsB0dLT8Pqmu4WchxZoeZp1GQW8yZOQpsnmqb
         Jzyw==
X-Gm-Message-State: AB4q+uF1EH1y773B13sS2PaqG51GryWCtxGuuagqwWGhe61EKDDyTItF
	Pv3Si7sQ6wNR0GDljbs9Xtvwvp4irlNz7XtE/JW1wrj72hRbMUB7Wbx+
X-Gm-Gg: AZFdTZegbRSqkisO+eF2f1pqiJR+FePVJ9TgacRurf3d0yGie7TXTmGoJz/1Vf193lF
	ewRKtxIwJg+vwsgefl+FE26ReBON5A535iCpdGRN/GTo8nmb4RykybWfUYtkx6Be8Yi85uL6beJ
	SK6UooBLCx6h+8O49DXJ7tDxv0kFrgF0FNIp2ITUaariOnUBhAY2kTDqIF+/qwAB1E4zttU+9Kk
	gfP+2cwb7H6G50BBr8NG/SB1rWBSwufHLmeeGkJONyXTilnyskWQdhI4sYQmuAMBEOUBen6tZhA
	xMw7wujTyEvhoEXvJ0YPMBrRg2xBEQf27Cs61rU2NZN3y8Blg7VMs+fkXuVE0RFLwVuTvj1v7Zs
	7HX6Ze4NITKbuEufVvL/+fcMkVOU52LC5gzEM1WWM3jmEEFeqz67Rove3uEk4q+glWqA3oh0EWU
	GJprtbECDmU813+ZdcCDTDscy8k1IT0cNO6uQwUziLJT7O+Qb884xC7XpYxg0nRIeuDhYhEVIZ6
	hADmsaSbW/DzO1rHYiNxgAUKKdwNADH/3oPRFMDFBZ+PjJqUUjKnTZU8Rv7J6c2xZUgPc1TRz/j
	JbHJQvYFH4DqTMFtu1g3XwA6WLY/aXkUT2Y=
X-Received: by 2002:a05:7300:6ca8:b0:38a:5954:46c0 with SMTP id 5a478bee46e88-38b2787c109mr43571160eec.8.1798749061098;
        Thu, 31 Dec 2026 12:31:01 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm113261647c88.5.2026.12.31.12.30.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:31:00 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] usb: common: usb-conn-gpio: free IRQs before cancelling work
Date: Fri,  1 Jan 2027 04:30:56 +0800
Message-ID: <20261231203056.3227920-1-0xbeac@gmail.com>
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

usb_conn_remove() cancels dw_det but leaves the GPIO IRQs registered
until devres teardown.  The IRQ handler can requeue dw_det after the
cancel, so the delayed work runs after the containing usb_conn_info has
been freed.

Free both GPIO IRQs before cancelling the delayed work.

Fixes: 4602f3bff266 ("usb: common: add USB GPIO based connection detection driver")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/usb/common/usb-conn-gpio.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/common/usb-conn-gpio.c b/drivers/usb/common/usb-conn-gpio.c
index bacbd8d..040d904 100644
--- a/drivers/usb/common/usb-conn-gpio.c
+++ b/drivers/usb/common/usb-conn-gpio.c
@@ -299,6 +299,10 @@ static void usb_conn_remove(struct platform_device *pdev)
 {
 	struct usb_conn_info *info = platform_get_drvdata(pdev);
 
+	if (info->id_gpiod)
+		devm_free_irq(&pdev->dev, info->id_irq, info);
+	if (info->vbus_gpiod)
+		devm_free_irq(&pdev->dev, info->vbus_irq, info);
 	cancel_delayed_work_sync(&info->dw_det);
 
 	if (info->last_role == USB_ROLE_HOST && info->vbus)
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

