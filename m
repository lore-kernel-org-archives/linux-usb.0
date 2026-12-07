Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796677791;
	b=0jcfMaO7JnG8ZZj+P/e/eASOPbo3lg4y6i881DpGvC+lcAWUQHkOCFpSoN32Ou6ZPOx6
	 emagsCxvR9Fqz41929jhioY91d/8dHB44Gh4EFIrOX+NUy7M8rOOGcvGltHMREh7Xl+GE
	 fRBeDJK2K1Yk9j+AfcD+eUzXSQB1vp5Mb6XNhGwBRIb526dCa2vewG6/OiSItTdS+/18H
	 QgcLIIVoHw62VcocagAFup0P2euHGWjRZeedf6EXObb1JGmWPOfc5Rl8/P0LDi873cE+k
	 HJH7xWOLe5/VULI7atx5viFwQV9FpS2uX+cdKhYWeEO0NrQWzNGFTPo2Ta34EA0QiFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677791;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=c8ZgAG9Ikwg1+5/64UYZa7Qi9XfmMHbNzXD4S1TJl/o=;
	b=wcOuP9Z1kEPUxhUqndsHrs3eqEUSJiGuKP22hPzb9mZ3/bk4Q62x5CZbvdfsMpaXLp0S
	 7JD2qOmUB9tmalV8VDytmms0oRDZqURKICgmjXoGaOASEGcBrPLgL+mRfVZN+cJc2TDq4
	 uLvw2XB25O8lKY+21xF9fywK5CsFQH4+DheM4fWxEb231YRCh+wrCPm50u5t5WMg8sfst
	 6Y18UdhGB0RFKOxiLbwWLhwlgcd6VokxuGVj56sZ+a8qVaeIKjXLQC5fic58Vj0sae+NW
	 ws8DmCVLHHZZEfyc86ve/ACXK6rm010FPTMoEi8LWa+mz7hdUcWviJfi53b10RcoX/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oy5JfZXn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 473C4606A339
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 21:09:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oy5JfZXn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796677791;
	b=QEFb/27/o5Ym0nUEq+kzK4JpVjImN3jP+mD1+UHjfp01xzAINC0spdw+sFNIcfpuvCzx
	 0PNwLmiJp+Ib2cki5Jm37KMlcyAAQUUif9JQQSC64c90or4siTyfUlFfxRqjTxuCdIJD9
	 ypX/KSR1oJFE4DWgwQebeFU5mwnnbeunA6z5DLc6uxbogM8tGOUYKeKyR98Fb9Hg/d9xQ
	 2SXGp1qFrWSoaOj5n7xAAea7yXsimVcb444zuHZlBSAEUUqYtwlApyEKzFVdd8eAnrJSt
	 3ADHP6gfL/aDp5t7+lnOWKmYf+zwNQUCPhlDoS7TVII4SLpRg/eYDNLNNzTgWo6zsPA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796677791;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=c8ZgAG9Ikwg1+5/64UYZa7Qi9XfmMHbNzXD4S1TJl/o=;
	b=wyKYQDlgprLyK5V5mNbIu1L/YoRe8cqR9SccR6Ef3znfKe6MPG/9YXgOTJRtLcU/O1qG
	 vvsURaOE2DUM3pvcMjOSIMNJjo43k6Giw1yCYnSIZ1qTZgD18bSXZTwCGbabaLL0X5ScU
	 RDH1jzsdNEOJciIeP0Se+Hk71Q+oVZJYcnHy74RQ8X6R7ciXiO07JJGob07ptTobN+5Cc
	 +ear/M5NsWbTqk5f3azYS7r0W1YJSNClSd1FzxFgZ3uJiO/cRF44hSPT+NBHABmPSOAk3
	 WDs2OcDbYTpgWjqkDcR7OIC0FLacNpVLOkvCpWb9aXTGK/Q2YmM3GIWgUBQVLy1ofLw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 79EFF1F00A04;
	Mon,  7 Dec 2026 21:09:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677791;
	bh=c8ZgAG9Ikwg1+5/64UYZa7Qi9XfmMHbNzXD4S1TJl/o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Oy5JfZXnCrKSodGi62ikUo10Fau4dhJb7YQ0UmIX5qDoWs4yg9QOEBZFZ+GSFvCJl
	 HNpQrgqnMmA/5B6MsXfo+cJYg0lIRgsyPFmjlZGvdLLSOjat6dfIxLBg/Z2nnUluk6
	 YBkmkLdHNerJC21AfNTqPhUqzG6RmSvWynBX1V52F2A9y50StLSegdfbXCzU35CI0M
	 FPG30zEeNU9DRJ5B+x0nQb2MvXg+pTpSnHQeg/SA1enfGSfvJCtn6axPqHpPFQOdtL
	 jB+v+tyTkg88xBQZCTgNoQcdrq9d9huX0D2of/TyiRvj64qYJqCg2zPUBRGNREUiM5
	 WghV7jTtL2New==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 08C7A50EFF;
	Mon,  7 Dec 2026 21:09:50 +0000 (UTC)
From: Malcolm Macdonald via B4 Relay <devnull+malcmacd.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 08:09:45 +1100
Subject: [PATCH 1/2] usb: dwc2: gadget: NAK OUT endpoints that have no
 request queued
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
Message-Id: <20261208-dwc2-gadget-fixes-v1-1-1568b806b095@gmail.com>
References: <20261208-dwc2-gadget-fixes-v1-0-1568b806b095@gmail.com>
In-Reply-To: <20261208-dwc2-gadget-fixes-v1-0-1568b806b095@gmail.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, Marek Szyprowski <m.szyprowski@samsung.com>, 
 Malcolm Macdonald <malcmacd@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796677788; l=3784;
 i=malcmacd@gmail.com; s=b4-relay; h=from:subject:message-id;
 bh=O+kWk710M2XrGf+10DAHyX3/20owJ9DA6JKVSr8N/KU=;
 b=ezm1ZWRnM6Jfl0uzxDJ06WK2LiCJZ8ImhUB0uH/4Po8vTAxYJY8PPP9E4uKLvh8YiCaeScH07
 wn7eOWdUI8gBclmnhMMyZTv53pOeBL+PZJ38sa2q1aF05mBrsZit6kx
X-Developer-Key: i=malcmacd@gmail.com; a=ed25519;
 pk=lNfzs8hyfkJEtisQEVZrLloLvayK2UW73syodewlHPE=
X-Endpoint-Received: by B4 Relay for malcmacd@gmail.com/b4-relay with
 auth_id=1785
X-Original-From: Malcolm Macdonald <malcmacd@gmail.com>
Reply-To: malcmacd@gmail.com
Content-Transfer-Encoding: 7bit

From: Malcolm Macdonald <malcmacd@gmail.com>

dwc2_hsotg_ep_enable() sets SNAK only for isochronous OUT endpoints,
and in descriptor DMA mode nothing sets it again when the last queued
request of an OUT endpoint completes. Such an endpoint accepts the
host's next packet although no buffer is programmed for it. The packet
stays in the RxFIFO that all OUT endpoints share, and in DMA mode
nothing pops it: RXFLVL stays set and every OUT endpoint, EP0 included,
stops until the core is reset. A USB reset from the host does not
clear it.

This happens whenever a function enables an OUT endpoint and queues
nothing for a while. u_serial queues no OUT request until its tty is
opened, and when the tty is closed it leaves the requests it had queued
and queues no more. With the gadget's tty closed, one byte written to
the host's ttyACM stopped the network of an ECM+ACM gadget (g_cdc), and
so did the 17th packet after the tty had been opened and closed once.
ModemManager writes such bytes by itself, as the port declares AT
commands.

Set SNAK on every OUT endpoint when it is enabled, and again when its
queue runs empty. dwc2_hsotg_start_req() already clears NAK when it
starts a request.

On a core without DCFG.EnDevOutNak (before 2.93a) in descriptor DMA
mode this still leaves a window: a packet that follows the last request
back to back can arrive before the driver's NAK. Buffer DMA sets NAK in
hardware after each OUT transfer.

Tested on an Apple A5 (iPad mini, DWC2 2.72a, out of tree) with g_cdc,
in buffer and descriptor DMA mode: one byte into the never-opened port
and 30 AT commands into a port opened and closed once are refused and
the link stays up (both stopped it before); refused bytes arrive once
the gadget opens the tty; ModemManager's probe, 200 MB of TCP each way
and repeated reconnects pass.

Also tested on a Raspberry Pi Zero 2 W (bcm2835 params, buffer DMA)
with the Raspberry Pi OS 6.18.60 kernel and an ECM+ACM configfs gadget:
one byte into the never-opened port stopped all host-to-device traffic
7 out of 7 times without this patch (built-in driver and a rebuild of
the same source) and 0 out of 5 times with it. ModemManager's probe
alone stopped it once on the built-in driver.

This change was developed with an AI coding assistant (Anthropic's
Claude, run through Hermes Agent): it traced the bug, wrote the fix and
this changelog, and ran the tests described above on the hardware.

Signed-off-by: Malcolm Macdonald <malcmacd@gmail.com>
---
 drivers/usb/dwc2/gadget.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index 7ef704568..0744dcf33 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -1754,8 +1754,12 @@ static void dwc2_gadget_start_next_request(struct dwc2_hsotg_ep *hs_ep)
 		dwc2_hsotg_start_req(hsotg, hs_ep, hs_req, false);
 		return;
 	}
-	if (!hs_ep->isochronous)
+	if (!hs_ep->isochronous) {
+		/* Nothing queued: NAK until something is, see dwc2_hsotg_ep_enable() */
+		if (!dir_in && hs_ep->index)
+			dwc2_set_bit(hsotg, DOEPCTL(hs_ep->index), DXEPCTL_SNAK);
 		return;
+	}
 
 	if (dir_in) {
 		dev_dbg(hsotg->dev, "%s: No more ISOC-IN requests\n",
@@ -4295,6 +4299,15 @@ static int dwc2_hsotg_ep_enable(struct usb_ep *ep,
 			epctrl |= DXEPCTL_CNAK;
 	}
 
+	/*
+	 * An OUT endpoint must NAK while it has no request, or the core takes
+	 * the host's packet into the shared RxFIFO with nowhere to put it, and
+	 * in DMA mode that stops every OUT endpoint. dwc2_hsotg_start_req()
+	 * clears the NAK when it starts a request.
+	 */
+	if (!dir_in)
+		epctrl |= DXEPCTL_SNAK;
+
 	dev_dbg(hsotg->dev, "%s: write DxEPCTL=0x%08x\n",
 		__func__, epctrl);
 

-- 
2.56.1


