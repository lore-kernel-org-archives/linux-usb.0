Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798470231;
	b=OXFlJlot2TvZFpRaGSSUCTDqbOT15bhyHnsO5AKPs5ShonZpNK01uxbTPVwm7fucYDmo
	 lnVk2fzZpDhM+PLvVMNqwkhZAnh3q0Qzl+PUCnhxwWhkyz3VpoJZC42vxhPvrqnPLEdKk
	 CznIZilX0IFGvuxlVWDBJbQpuwKVnHJiatStUE+w0UipJ5PEk8iCvinQ8mjEp/nMvB8l6
	 OBbcLkwARSlV9RPo0FAZCz1+SM8zNzRctA1aAZFxXMd6Np4oA9Uo1cQJeCRBpxEYtrZPM
	 S5Ids0T3qjZ0+fh20WplO5/grknnrGzS2wjNHwk3TzXbe90whpApxY6niHvqwPYo3Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798470231;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0KhgPN3PtGvICeQC6T7Cl1PtH6w2H4u4CQHmzE8/ZTA=;
	b=lgw78cCvmQRE+22QHxnT8gSOt/NZBM9XleujamdzI0Kefi3MA56oi14qG+ACl3WotLDm
	 uUzLT90S++PFgqUi/jPrtUIcEbFU9tQK4jaSNUMIhV9QGgvFW0onZpkqikleVVL2KvO6R
	 gVqTibOoBgVWc87/4K1rdRLWM9dNbDZNT8TgyZGCxKkP7aC60XFzgCS34Bb3W4stVNd3L
	 gJs8apt+YbV3T9Mmed+n/cS6c5hMPHfsrU4oGr1MkkKf43w0zc+g0AJ9nNTcvcuUf9A8m
	 qw8prGjWuKz96uASjQqWRgbKg2h98T1O+9sGovpaf/jJTIg4H5+hbp9xI5UB47qGooA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F/RXPsah";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E920606A683
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 15:03:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/RXPsah
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30C9C1F000D9;
	Mon, 28 Dec 2026 15:03:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798470231;
	bh=0KhgPN3PtGvICeQC6T7Cl1PtH6w2H4u4CQHmzE8/ZTA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F/RXPsahPBvjbNwXLEErRLhmXy6bO4iLadNhXyuq3j2hlmo7jmCCLi3RO0h5nadvF
	 Sx8scKioHiN0iAcqxulja6UkCN9HcGUxnFuWsrXCW1Gu530CBkjR68LKP+Xi3z3BS7
	 JmlyunfUlR1miugh+sFiWi2YIuKbqGTr3Trj042XS6LfyixnQxV0/8DNnlm7l2h8oI
	 KnMI40YnOTxS9bo86cpjmkMKIi2saLnLTDUSXzzObNmJu7C5SNAsth9sDYfTXQ4TNu
	 IBk0ftAwIFnsoLXedw0qMrzBet65ACEiSEnNrIV6K/KSBvJVpinUX7fAZ5iCyahGQe
	 eZ8ALZMqQW42g==
Message-ID: <sashiko-outbox-290565@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: cdns2: fix DMA leaks on start failure and
 remove
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yongchao Wu" <yongchao.wu@autochips.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261228145312.184861-1-yongchao.wu@autochips.com>
References: <20261228145312.184861-1-yongchao.wu@autochips.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 15:03:50 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usb: gadget: cdns2: cdns2_gadget_remove() frees DMA buffers
  before IRQ free
- [Medium] usb: gadget: cdns2: cdns2_gadget_remove() frees EP0 DMA while
  ADMA active
--

commit 751812fcbfc20ec29472001d15b22c24a44a5935
Author: Yongchao Wu <yongchao.wu@autochips.com>

usb: gadget: cdns2: fix DMA leaks on start failure and remove

This commit frees endpoint TRB rings on cdns2_gadget_start() error paths
and adds dma_free_coherent() for the EP0 setup buffer in
cdns2_gadget_remove().

> diff --git a/drivers/usb/gadget/udc/cdns2/cdns2-gadget.c b/drivers/usb/ga=
dget/udc/cdns2/cdns2-gadget.c
> index 8719f1f86e610..b23f320c20ff8 100644
> --- a/drivers/usb/gadget/udc/cdns2/cdns2-gadget.c
> +++ b/drivers/usb/gadget/udc/cdns2/cdns2-gadget.c

[ ... ]

> @@ -2418,6 +2420,8 @@ void cdns2_gadget_remove(struct cdns2_device *pdev)
>  	pm_runtime_put_autosuspend(pdev->dev);
> =20
>  	usb_del_gadget(&pdev->gadget);
> +	dma_free_coherent(pdev->dev, 8, pdev->ep0_preq.request.buf,
> +			  pdev->ep0_preq.request.dma);
>  	cdns2_free_all_eps(pdev);
> =20
>  	dma_pool_destroy(pdev->eps_dma_pool);

[Severity: High]
Can freeing pdev->ep0_preq.request.buf here race with
cdns2_thread_irq_handler() and cause a use-after-free?

cdns2_gadget_init() registers the shared threaded IRQ with
devm_request_threaded_irq(), so it is not freed until devres teardown
runs after cdns2_pci_remove() returns.  usb_del_gadget() does not
synchronize it, and cdns2_usb_irq_handler() re-enables masks on IRQ_NONE.

CPU0                              CPU1
cdns2_pci_remove()
  cdns2_gadget_remove()
    usb_del_gadget()
                                  cdns2_usb_irq_handler()
                                    wakes cdns2_thread_irq_handler()
    dma_free_coherent(...)
    cdns2_free_all_eps()
                                  cdns2_thread_irq_handler()
                                    ...
                                    cdns2_req_ep0_handle_status()
                                      write ep0_preq.request.buf
                                        <-- use-after-free

This introduces a use-after-free write to ep0_preq.request.buf and a DMA
use-after-free on ep0_preq.request.dma during device removal.  Freeing
the IRQ with devm_free_irq() before releasing DMA resources (when the IRQ
was successfully registered) would close this race.

[Severity: Medium]
Can EP0 ADMA still be active when dma_free_coherent() and
cdns2_free_all_eps() release the EP0 buffer and TRB ring?

cdns2_ep0_config() enables ADMA on EP0 OUT and IN, and
cdns2_req_ep0_handle_status() queues ep0_preq.request.dma onto EP0.
cdns2_gadget_udc_stop() only resets endpoints in pdev->gadget.ep_list
(omitting EP0), and cdns2_gadget_remove() does not reset the controller.

If an EP0 transfer is in flight during unbind or hot-unplug, hardware
ADMA can continue accessing the freed coherent buffer and TRB ring,
causing memory corruption or an IOMMU fault.  Disabling or resetting EP0
ADMA (or resetting the controller) before freeing these DMA allocations
would avoid that.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228145312.1848=
61-1-yongchao.wu@autochips.com?part=3D1
