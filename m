Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653138;
	b=GFuPtUegJ521+g5MA5LOgsgbSL8/glae9jP7sA+cA/EX1aPoX6RDxHGghcgpdncw2gEw
	 AC79STl8Ke1RFbhJ02ALH1lwTwDRjQtdi/Ke6NuzJoU9PzqrnZRnKrE+H5bZdV4LJceB5
	 8lamlhx9yz09HEeybeVqdkGwUUP02IE/aJSx2rbg466rXIyz/WDSCl12bSdMigkpXfeoa
	 MIpK2Nts/deRN2YXaRxvo2UwiI/95K13BiA2wszUA+DPrd3PiScv70+2cje3k1SFesUfs
	 zUAqVjZAbY1CW7nZ1MCo+tTCA0HZ4ioDi2F5Cht81SezkHORCEzWXVUNTQMMDkhIYAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r/kO4HyvKylpXcU3egsY57sWoXX6WBucN8A9ulanIwk=;
	b=T/EEBdvBEe4GC2fnnYOOdirSpryeAsMlV7mb1dnEZ+yAWBsOfCexeanoJdDqeFTamoAu
	 QOYNoH/yT3gP4kCzb9QJQsFhW3EbqyLn+/K3W/FeW8PDqqiTKVXDPr7n/t7OQqyfG8tSf
	 oSBnovm2ybc9HZBCrbN8Az05p3UkClGELOg7xc2Xt6LGPDYpgMMQEpg5pvi5+gZAiy9qY
	 aSjBeOWmqCqNT78xu6FUQwAIesMy+fn1A/nkWNfLTD8OFCpSEBk66DlzvakYF1SKGQrvh
	 ka65gYs5c/KsqXC56d4kifOVfdYBeVUg23wdXtZJ8tLEfghTWBtsMi73Y8eaAXubEPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YssLFSQO;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0522E606A683
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 17:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0522E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YssLFSQO
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bbada0ffb8so2656472a91.2
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 09:52:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798653137; x=1799257937; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=r/kO4HyvKylpXcU3egsY57sWoXX6WBucN8A9ulanIwk=;
        b=YssLFSQOWMYDPpqP61qnpZn95WQLPrPzI1DcPPtq5ESgtRAsc865sUQmZhQUfBXU9J
         mYR5o6BhW3FqAxrKTKl8dNOyHL9sY2VDJhQY1MpuQ6/ZIsk+SLQTsavfB3HPyFMsDzhY
         TWhNA1edS2WeOzTLzrSNRhVuM59Npym/AgTNT7ON9gRqLmW6icK0gAql7AxZ/EjMS0QD
         36SRfvIDjh4P2OaqjQE1F9/QZmbzljRpmIKnw3GY2hdIEPMMkq+KxDvuqBJJ91H2JOvM
         98EvVQWhnrcR5aqZZoFwAeCvesfpWzrV23/+4VX38h67gQsv6ee6U+RlP2coS2vxZ+te
         i+zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798653137; x=1799257937;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r/kO4HyvKylpXcU3egsY57sWoXX6WBucN8A9ulanIwk=;
        b=GTOPmwxXcZlquov3yzMLMR0/SnIOk99kH1CKhhcVdZmKwT+/p2FEV2zabzSEwpnUoJ
         Ixq3MddyTqWxMfOpH+YY2T8M5SYpeWvp+IhnLhNkwaoTJH2h7kBprZdvW2rx8y2MyCAf
         R8X0shV3obZYxpnhvtLJ5trYX3hIt7glgzNI7OwWT7W/xijaCcH+eKIAIXeV8qCuYy3x
         i4dy7fpKieIkQOLifTZrRd0N3YoSSVomcew2msoyhDVHC3HtR55ipNpYrV0yrdTDpNzA
         hQ+1Jko7fwi7ru0zL8Vj5cNwguikmUevYMI/mzhdbfPa7YLjGdf/Ru7gcc8AhAx2k2JD
         aXHg==
X-Forwarded-Encrypted: i=1; AL+hErFKvq68oVmC8SmtvzejqvuWOuAb/rWhO4ZDEJ9JGD8RHAy1eUvQdFgDZtigarmZeX4Q4hspY+JwcEg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBIUNAhSbCTk4Ipf885VdunzZ+G02FDfdvQnWo42o3rNJXDaU7
	ieRNPf1imcAn7YZFnOPXPtcChxaR1iMLx7UDNZ1U2xbK8NEdrl+IbGXo
X-Gm-Gg: AZFdTZf5CPbs1/CKM/0aO0S2PLB1I54woM2aaZHEKiAX3chLRXPVXApmNColYDX14Es
	/xBD7dlATczkjLx0A4boQcvH1b0PV5unHTPKBpKsmMdu26EC/76gHtJJnZQFL8jxDw7MijTL/d1
	62FGCLnhuZMxmkSpZB0QezIOuW7ZQMNIELC9PGv6EJeH3YFh+qBjkrJ1T23+xjy1twS1wN1tDDI
	CfMbhCcnrz9753hF2lP8fni8FgT1rESZYwDZ348gMufVgs2w+XY+OSd+Xyeg1sZ092o1EZ7Q1ED
	o1mfqn6/mQV17chZ7cZuKAQNXBT6iG+NNV863oPfrWxXoAwumApn+XtGP5ZBjx3HE/ubsUR9wTv
	gAeza2JvetOPjKt3mkC2FNGKKBOKtDWThsJmyR2C7akFMGmHZPXefqzr/eTpb1wF8duXYZwjXUC
	xVwOFjwjbCkeRmivcOLvvrPWcwFpWn7cZv5AgbrsZyTGPnu3oU1yzMB8UE5+0CphjjRvRjRP7Zc
	Gk7wL2eyE8iwrHqWNSDBF0BhfQG4Zf23twLkDSbFFTvwoa3VNS4xJLz2VfFVVVLve3Tk9YXUgCt
	tO9jM0colP0rnMJNMd8Q0peF7ucSGdEydA0Zlh/fiwhiVRphuzsM3TK8
X-Received: by 2002:a17:90b:4407:b0:3bb:73bb:766b with SMTP id 98e67ed59e1d1-3bbbb7ca330mr20657840a91.65.1798653137266;
        Wed, 30 Dec 2026 09:52:17 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm55274422a91.17.2026.12.30.09.52.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:52:16 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Fan Wu <fanwu01@zju.edu.cn>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-usb@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	stable@vger.kernel.org
Subject: [PATCH] usb: gadget: aspeed-vhub: free IRQ and disable clock outside spinlock on remove
Date: Thu, 31 Dec 2026 01:52:10 +0800
Message-ID: <20261230175210.1827302-1-0xbeac@gmail.com>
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

ast_vhub_remove() calls clk_disable_unprepare() and
reset_control_assert() while holding spin_lock_irqsave(&vhub->lock,
flags). Because clk_unprepare() acquires prepare_lock and may sleep,
this triggers a sleeping-in-atomic-context bug on unbind or probe error
rollback.

ast_vhub_remove() also removes port devices (freeing d->epns), disables
the clock, asserts reset, and frees vhub->ep0_bufs without freeing or
synchronizing the devm-managed ast_vhub_irq() handler. ast_vhub_irq()
checks vhub->ep0_bufs outside vhub->lock and vhub->ep0_bufs is cleared
only after dma_free_coherent(), so an in-flight interrupt can run on
clock-gated or reset hardware and race with buffer teardown.

Mask and acknowledge interrupts and free the devm-managed IRQ (storing
vhub->irq only after devm_request_irq() succeeds so earlier probe
failures stay balanced) before removing port devices and draining
wake_work, and move clk_disable_unprepare() and reset_control_assert()
outside vhub->lock.

Fixes: 7ecca2a4080c ("usb/gadget: Add driver for Aspeed SoC virtual hub")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested on x86_64 gcc 15.2.0 (CONFIG_COMPILE_TEST=y,
  CONFIG_USB_ASPEED_VHUB=y/m, make W=1, 0 warnings). Reproduced both
  the sleeping-in-atomic-context bug in ast_vhub_remove() and KASAN
  use-after-free in __ast_vhub_simple_reply(), and verified 10/10 clean
  iterations post-fix in QEMU with a DT-overlay harness; not tested on
  physical hardware.

 drivers/usb/gadget/udc/aspeed-vhub/core.c | 28 +++++++++++++----------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/drivers/usb/gadget/udc/aspeed-vhub/core.c b/drivers/usb/gadget/udc/aspeed-vhub/core.c
index c8a6989..46ff985 100644
--- a/drivers/usb/gadget/udc/aspeed-vhub/core.c
+++ b/drivers/usb/gadget/udc/aspeed-vhub/core.c
@@ -263,6 +263,15 @@ static void ast_vhub_remove(struct platform_device *pdev)
 	if (!vhub || !vhub->regs)
 		return;
 
+	/* Mask & ack all interrupts before tearing down devices and clocks */
+	spin_lock_irqsave(&vhub->lock, flags);
+	writel(0, vhub->regs + AST_VHUB_IER);
+	writel(VHUB_IRQ_ACK_ALL, vhub->regs + AST_VHUB_ISR);
+	spin_unlock_irqrestore(&vhub->lock, flags);
+
+	if (vhub->irq > 0)
+		devm_free_irq(&pdev->dev, vhub->irq, vhub);
+
 	/* Remove devices */
 	for (i = 0; i < vhub->max_ports; i++)
 		ast_vhub_del_dev(&vhub->ports[i].dev);
@@ -270,24 +279,18 @@ static void ast_vhub_remove(struct platform_device *pdev)
 	/* Final drain; the worker takes vhub->lock, so stay outside of it */
 	cancel_work_sync(&vhub->wake_work);
 
-	spin_lock_irqsave(&vhub->lock, flags);
-
-	/* Mask & ack all interrupts  */
-	writel(0, vhub->regs + AST_VHUB_IER);
-	writel(VHUB_IRQ_ACK_ALL, vhub->regs + AST_VHUB_ISR);
-
 	/* Pull device, leave PHY enabled */
+	spin_lock_irqsave(&vhub->lock, flags);
 	writel(VHUB_CTRL_PHY_CLK |
 	       VHUB_CTRL_PHY_RESET_DIS,
 	       vhub->regs + AST_VHUB_CTRL);
+	spin_unlock_irqrestore(&vhub->lock, flags);
 
 	if (vhub->clk)
 		clk_disable_unprepare(vhub->clk);
 
 	reset_control_assert(vhub->rst);
 
-	spin_unlock_irqrestore(&vhub->lock, flags);
-
 	if (vhub->ep0_bufs)
 		dma_free_coherent(&pdev->dev,
 				  AST_VHUB_EP0_MAX_PACKET *
@@ -375,15 +378,16 @@ static int ast_vhub_probe(struct platform_device *pdev)
 	writel(VHUB_IRQ_ACK_ALL, vhub->regs + AST_VHUB_ISR);
 
 	/* Find interrupt and install handler */
-	vhub->irq = platform_get_irq(pdev, 0);
-	if (vhub->irq < 0) {
-		rc = vhub->irq;
+	i = platform_get_irq(pdev, 0);
+	if (i < 0) {
+		rc = i;
 		goto err;
 	}
-	rc = devm_request_irq(&pdev->dev, vhub->irq, ast_vhub_irq, 0,
+	rc = devm_request_irq(&pdev->dev, i, ast_vhub_irq, 0,
 			      KBUILD_MODNAME, vhub);
 	if (rc)
 		goto err;
+	vhub->irq = i;
 
 	dma_mask_ptr = (u64 *)of_device_get_match_data(&pdev->dev);
 	if (dma_mask_ptr) {
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

