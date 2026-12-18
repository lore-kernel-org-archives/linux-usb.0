Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596910;
	b=RIK/eRxL87/vRXmQsYwMLqsnj7Ej2xFOhcOI9/VxsjLHlb7K5uqC3z9zsB6rcEBi6EwY
	 jZ5xdfKzYmmksfXws2FcuMjJQiXIgk5bEVHViVAJylGYPYDz8f6gI6UK0AupsG5qCUNlG
	 NxZDUV5iHk6xvaXWptt9MndzRWeyWIMpVWVqHesjgJTvI8Q+WeZcJutDDTvx1S+S++dNl
	 otlh1TIuTSvErNDq2sjIg5k88qm08aY3VG5u7NafwGDwJdS/NhAIjCsJ9A2E1FTvL9CAj
	 XoW8FdnLU4osiz1hapLFMqq1AAN0jDgRf0cUDh8dDHp1n/HIiXEcWXbn3EJTLMb57Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596910;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=1StikpZJ3KGIZ70dduBrsMSgAtd96I6ni+e+zAXBvdk=;
	b=oFOqk9cgVYL4VgeV+V81euATpM/p8J39fAmUKP1sC8gWlt16h6BcvAkD+W1FyrTYQ/0G
	 gOQeX/C4ibwDPijouuEUtgSbWFNlngoh3jLqk3vTlY+y7eGCvU0FwiG1wneFghVxIlv8e
	 D6lL9+2Dozi80f00MV8wJhIKCeExUb6AJqvRCcnwE3GpCf/t6ZtQnc+EFVEHft03/1qJF
	 fG7tR+ES+z81rk5lHAOnxS9tfBT00a+V3EXCWw2gD1b4eBx49MvsdkVr/1CMX6ahOAYXl
	 QvoxpXmXA5J9Rvtzh0ZBbpGUEfmdkzyBLhqWMvfiteZcpxtAQcI1fJjwZS74OzZ80dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DkZuL8LY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 569CE606AF68;
	Fri, 18 Dec 2026 12:28:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DkZuL8LY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CD9C1F000DD;
	Fri, 18 Dec 2026 12:28:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797596910;
	bh=1StikpZJ3KGIZ70dduBrsMSgAtd96I6ni+e+zAXBvdk=;
	h=From:Date:Subject:To:Cc;
	b=DkZuL8LYskMrtF9j0EO4+SpMJ9OnGF1voFGE2UpIiUK+5pVkb4HpYb5XpXI9IJ4Q7
	 T1hbRUhzteC5sRmIG2MIGMbua3BLdIRTOz7K+GMsFNhOkyTldRv3/0N3LQXUZX4N1c
	 9iudMfBQ/VqkQZakq4+X+PrHoplZa3R8yEaLKO8G/vgGkIAXiAFAU0cKuNq4KF1iSC
	 lTEsjfYs7WmPkJbV+Zr1lFZoR2XmzH02bxq7klPoVGw+bhBYif4R6ZKMOFenJiw0l4
	 5MKBzwXrG7jhw88XEBseEPoQ+Irce7oWjaNk9YvqUy13RIgBCxvkPzjbYFlx2FhwzH
	 SZ/FL3Jzs2NVQ==
From: Joshua Crofts <crofts@kernel.org>
Date: Fri, 18 Dec 2026 13:28:24 +0100
Subject: [PATCH v3] usb: musb: shut down USB PHY before platform exit in
 musb_remove()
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
Message-Id: <20261218-usb-uaf-fix-v3-1-020a7993d4a8@kernel.org>
X-B4-Tracking: v=1; b=H4sIAOcmJWsC/23Oyw6CMBAF0F8hXVvTByC68j8Mi7ZMoT6omUKjI
 fy7BTeYuLyTmTN3IgHQQSCnbCII0QXn+xTkLiOmU30L1DUpE8FEyblgdAyajspS617U2txoKE3
 OWUHSxRMhjVftUn9zGPUVzLAQy4ZF/6BDh6A2Kjv8qJFTTrWSsqyODTNKnm+APdz3HtvF6FwYP
 L7XylEsv/63iyI5xkijhZKVaoqtU8/z/AFZnuok/QAAAA==
X-Change-ID: 20261120-usb-uaf-fix-ff4cbe6c4105
To: Bin Liu <b-liu@ti.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@pengutronix.de>, 
 Felipe Balbi <balbi@ti.com>, Johan Hovold <johan@kernel.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>, Joshua Crofts <crofts@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797596908; l=2129;
 i=crofts@kernel.org; s=20260422; h=from:subject:message-id;
 bh=7AG7ysoH0Pv0uxwB8DtZEp9UNIPByNj6oUSnuNlQpiI=;
 b=HONi7w1sJVstjo7WB28brz8Crh/6/TxPfOgQ9Cppu00S1YLdGjhNZWHIM1wqdT22NmgijTrgL
 Bbo3naKxAXXDSik/ni+lLc53qT4fj7jljTPX+NQB0MWpQLTi5UmBjS5
X-Developer-Key: i=crofts@kernel.org; a=ed25519;
 pk=Xd+UVoRPiiI0K3LHQ2XIcXmO0jvVuFTv9eTx3lgBphI=

Currently in musb_remove(), musb_platform_exit() can drop the PHY refcount
before usb_phy_shutdown() is called. While this could lead to a
use-after-free if the PHY driver is concurrently unbound while removing
the controller, it is unlikely to be a real issue in practice.

Still, reorder the function so that usb_phy_shutdown() is called before
musb_platform_exit(), the same way as musb_init_controller() does in the
error path.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-d180c2b9-0006-4638-a22b-13df8c201235
Fixes: 39cee200c23e ("usb: musb: core: call init and shutdown for the usb phy")
Signed-off-by: Joshua Crofts <crofts@kernel.org>
---
Changes in v3:
- Change commit title
- Reword commit as it is unlikely this could be an issue in practice
  (still, good hardening, thanks Johan)
- Link to v2: https://patch.msgid.link/20261120-usb-uaf-fix-v2-1-cc3cb2a38ad5@kernel.org

Changes in v2:
- Rebased on usb-linus branch
- Link to v1: https://lore.kernel.org/linux-usb/20261107-usb-uaf-fix-v1-1-ba33689d0ca3@kernel.org
---
 drivers/usb/musb/musb_core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/musb/musb_core.c b/drivers/usb/musb/musb_core.c
index eb29ae47697c..1715ff1dd424 100644
--- a/drivers/usb/musb/musb_core.c
+++ b/drivers/usb/musb/musb_core.c
@@ -2651,6 +2651,7 @@ static void musb_remove(struct platform_device *pdev)
 	cancel_delayed_work_sync(&musb->finish_resume_work);
 	cancel_delayed_work_sync(&musb->deassert_reset_work);
 
+	usb_phy_shutdown(musb->xceiv);
 	musb_platform_exit(musb);
 
 	pm_runtime_dont_use_autosuspend(musb->controller);
@@ -2659,7 +2660,6 @@ static void musb_remove(struct platform_device *pdev)
 	musb_phy_callback = NULL;
 	if (musb->dma_controller)
 		musb_dma_controller_destroy(musb->dma_controller);
-	usb_phy_shutdown(musb->xceiv);
 	musb_free(musb);
 	device_init_wakeup(dev, 0);
 }

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261120-usb-uaf-fix-ff4cbe6c4105

Best regards,
--  
Joshua Crofts <crofts@kernel.org>

