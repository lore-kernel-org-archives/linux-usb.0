Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554277;
	b=aqlC9Ra/dO5dX+DdSdCNSi11q5Z8+p8vQWpSB3gqZQ3tq1wZtE5pdCKHZxpcdqu2EwVD
	 ufw//0yc0qIrUeWkeW6I+z30QzJQHxEB1Ngosz+N4sFMFHL7s/reN0uPhmxKD2vtjesci
	 egXiC5kUNttkNgYKmLtiVj9ga+Q0SyGnb+or+m2oG/dJMQnPJe/cPFJdlV0QevED+a0MS
	 reisXbH/taR11aIvOi2fLrZd2m8R/WtDKtq11+8Dg1rH0do4j8VwrGr0Dm0FY4Zj0z8gb
	 UBHPCxw2xx+z99VsKAsiz+zZUad/xaryeCEYayGx6utofcaF74lzf0RoYll9QAwxcGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=LRbjIhL3jDrfhNThO4dRzZJipMlWWL7XdpjHzafp+94=;
	b=WygBBUb+UxeDH0q1q+VtA+sHnPb887y6Si1nALdyeoAD2SiQtdIqrvB/pACnfPwzT638
	 tqJdP2tuO9se+YmBdcmSwYb5daMvsJBX7+rGQ0Iv3fZk20jciFwe7c4hXKVx3r92eKT69
	 fm3IUzeArdhm5aljY+iCyBb6L6sANHaofFvVMsfr9O7EcYpApWPaC/ezDNvh2nprFIrRA
	 IA2Y9k8yMVIhnd9e4ME+NLpIfkaeu4ek8SgnrxuVQtDyBjq2WVCZWU7SSBoXn3kD1RkAQ
	 +r5jkv4+F6U4MO0QknV2zVjJBoYKugBiaBFRCiGWv4BKY/4a/+dNbHGGJ3wAatRzJsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="DS6ug/x+";
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 908D4606A31F
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 14:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 908D4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=DS6ug/x+
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1cd844d8719so1411775c88.1
        for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 06:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1798554275; x=1799159075; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LRbjIhL3jDrfhNThO4dRzZJipMlWWL7XdpjHzafp+94=;
        b=DS6ug/x+xQakaBCSvrD3HQ/9XPNwQf8gBAS5dCjV9F4aYSVjj+riz2pyz4+rCmzePl
         ZjRFdVGMaEcmyH8aceTjEkLtBYWeC5IQLCsLTH4x+NRHOOCYTctPpEJPDBYYbbQZPm/9
         Q8qhW3wAGG4/L4ydrPR2XU0cH8WLtv40Gx43k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798554275; x=1799159075;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LRbjIhL3jDrfhNThO4dRzZJipMlWWL7XdpjHzafp+94=;
        b=BQLhnZFwBNxH6S0vi5BHMkkxRfpKKZvhX2v5nNuKL/GRN8HUYA/IMwfT5VrivknIUl
         C9JoNEIP1r37qFGGk3lFyOF3D3jU+Vv45uVU++5NPgjRNVueqc289p/aUJ/zHKx/lygb
         pZrccLtIqVadZlyJe+WOHaAL1nEu4RsEy1Loq04jHLl6Gr5n3LXysQw+ePxazjQAJpiw
         xBBobtfk4ZSE22+IU5TQlyWktXAUMProN6vY/cqEZg5+5DaBPnZxAxyFDZs3z1R2G06b
         zJXpRoXve8zt73buLiPC1Gmh7e4dU2TlFxuldNbpw1wIrQsQkuavkMWsQFAmpmGbUnxe
         55Aw==
X-Gm-Message-State: AB4q+uEYcX+r4ddI009Dm3/1Rf19o0wTvgYrOBZFp8pAO+WRW2Z3UaSF
	AbSJFvwwUMG8bGS23vBpGxHEzZk1QP8b8RhdkJgcqrHE+pvNXYiV20HA1tkV4LFZIA==
X-Gm-Gg: AZFdTZfnkPDkEDbhXbuJggaS+8z2+j1Wd+sOi9Xf4qQ5nzez3zH2dKguXb5kG3Zf4ge
	wYsww4ky8jxyFdy8VuOzYEvyQXODBpReK+2Kn0kjjjVKLj5b+aPpowmiS+0SA78AQsSUDaWpk4X
	oBuOkJWunH90ZtYCEzjHIXsK8Ijj7IxOQpbWfUmzvf3B1PaK1aavkZSJUhx/6F6mPPmmsl7nq6B
	egX+J1qth6q63sHFozj6y9CNJZAZcKJ79wZwEYrJQBkq2cTofL+LR312nXnlsB4Q1CXIgRz9x7k
	vla7QjBlkq9UgpskChbmk0b4jvXSp/+9UQbACgB7C4tJEYIjBB5IOJXLROYcBQ3eFNsRfLS8uVu
	U52fTnIZrBndpDvSzaE28g4a+D8CzzXGTywRNcIp4kkb8jHs6AgqrWyFIuLweG5tyELTbpC2x4J
	0UTygUbOyn5IawD3fl6cByYVO0jSz4n47WdcMOnsF/HFDpFlnq+HRi+4AKDHYCb9U6qUT5XmVc4
	hLX/YkTRzNzI7s3q2a7cyXhD5zAvH/ZTdFyQ+zPzRLD+2gprnkBLDO5xL6A3M9t1feQj98VwMbh
	AY6qn+a2mDA7zfokWUk2U6XZr67V921HGxwkZcS6X31eWETOhSqcXMb9JlBrwAHedMETm7fU84C
	D+AQ5ZYAmHym+OLXjT0Cn0AhYISDn2OBVg/tuV2XW
X-Received: by 2002:a05:701a:cc94:20b0:1b7:8093:dd0b with SMTP id a92af1059eb24-1c9b2109cbamr19987769c88.1.1798554275323;
        Tue, 29 Dec 2026 06:24:35 -0800 (PST)
Received: from fshao-cloudtop.c.googlers.com (244.140.236.35.bc.googleusercontent.com. [35.236.140.244])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm80935728c88.2.2026.12.29.06.24.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:24:34 -0800 (PST)
From: Fei Shao <fshao@chromium.org>
Date: Tue, 29 Dec 2026 22:24:10 +0800
Subject: [PATCH] usb: xhci-mtk: re-enable host on suspend failure
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-b4-xhci-mtk-rollback-port-power-v1-1-5e2dd1d8af9b@chromium.org>
X-B4-Tracking: v=1; b=H4sIAInCM2sC/yXNQQ6CMBCF4auQWTuJTImNXsW4aMsgI0jJtCgJ4
 e5W3bzk2/xvg8QqnOBSbaD8kiRxKqgPFYTeTXdGaYuBjnSqiQh9g2sfBJ95QI3j6F0YcI6ay7x
 ZsTG2tfZsvHEdlMqs3Mn6e7je/k6Lf3DI3yzs+wcRvMupgwAAAA==
X-Change-ID: 20261222-b4-xhci-mtk-rollback-port-power-437d7793b3af
To: Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Mathias Nyman <mathias.nyman@intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Fei Shao <fshao@chromium.org>
X-Mailer: b4 0.16.0

If xhci_mtk_host_disable() fails, it returns an error without unwinding
the host controller and port power-down. Because xhci_mtk_suspend()
aborts on that error, the PM core skips xhci_mtk_resume() and leaves
them powered down, causing subsequent xHCI commands to time out and
attached USB devices to be lost.

Explicitly call xhci_mtk_host_enable() in the suspend error path to
restore the host state before restarting root-hub polling, and skip
restarting polling if re-enabling fails.

Fixes: 82dad9fb68fb ("usb: xhci-mtk: check return value in suspend/resume hooks")
Cc: stable@vger.kernel.org
Signed-off-by: Fei Shao <fshao@chromium.org>
---
 drivers/usb/host/xhci-mtk.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/host/xhci-mtk.c b/drivers/usb/host/xhci-mtk.c
index 45ec1e98c287..37a19c4a4a8f 100644
--- a/drivers/usb/host/xhci-mtk.c
+++ b/drivers/usb/host/xhci-mtk.c
@@ -763,13 +763,15 @@ static int __maybe_unused xhci_mtk_suspend(struct device *dev)
 
 	ret = xhci_mtk_host_disable(mtk);
 	if (ret)
-		goto restart_poll_rh;
+		goto enable_host;
 
 	clk_bulk_disable_unprepare(BULK_CLKS_NUM, mtk->clks);
 	usb_wakeup_set(mtk, true);
 	return 0;
 
-restart_poll_rh:
+enable_host:
+	if (xhci_mtk_host_enable(mtk))
+		return ret;
 	xhci_dbg(xhci, "%s: restart port polling\n", __func__);
 	if (shared_hcd) {
 		set_bit(HCD_FLAG_POLL_RH, &shared_hcd->flags);

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261222-b4-xhci-mtk-rollback-port-power-437d7793b3af

