Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797661290;
	b=MgxvLnmr0AtpXAr0leVYfn69KNp7V3E2b63xwbxLDrp8QSuwJ0e30X53Pmb0h+QS90AK
	 a0kaewtrRmbl7DVWolhXbI/YIy/tTJdPvPN4pQLDVIPXCfwsWgzAZGrBk6tzAYBDPscp7
	 zsZrYjoLVaC4JQjjJCpuPQilAXce7jZh4phhndHXCLkRIPnmMm6Iyn/Np4Am8xNQLthcw
	 b7k5HdUjS3VEsx4OJZukcTt7LQnr+hwzd5kG/JTXU3rPwJ0FqejmQLhtG8ySWrVqjQp13
	 4UvYFJADFLdsVnkl2tzysEudVBaUvutUihMmldu0dLMwTaIrFqfQnlhX+W+SaOgb4fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=nrjzmQ7DDHOam+I7aJ/oyikdsupTrHiY8Fbw+2HKl7M=;
	b=E3OMAaA4qBN7y+2fWy8yC4EZSINO1rhPfnesUWcYQfZjFrokEWz86BRRiOginoLcCyXt
	 cMrQBJoGSnQyQeQZpSDUwzen7QgvXYS6JYiWa9bdKZkpKnNIRmYGlB/tzBqwzHLtgeqSv
	 LXPoMpLggkXesPgppIqxRDpXBxvfBLbMvUuEVCfrOiiQLKwza63K+msRvXdGR+Wcak3w+
	 Fx06wWOnkvCMg1nIU/jRNdrqMpGMCC0ic80lirTbycRZilBfZBWOjbyFvevag3A/Ug0id
	 m6pAG6nqu8pyotFOmsoCk7Bz/rUHvV2ig7SNoyBl6kfbj+NAD6epH9IQHkl3KlYgHJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rdbabiera.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eFSlUgYM;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96CC9606A698
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 06:21:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96CC9606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rdbabiera.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eFSlUgYM
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b94b4d05a7so2036769a91.1
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 22:21:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797661289; x=1798266089; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nrjzmQ7DDHOam+I7aJ/oyikdsupTrHiY8Fbw+2HKl7M=;
        b=eFSlUgYMKhmdF4FmdQ8ewA/vc+EcSrEKzBUrqozVlEULDGBfky8P3H1YWcS6mFv8uc
         Qv168L8ggOSgOrLdhfRcrHN+vS9SiFDHpwiCls7gZi+lHu+49X9UTDbWHIYTG9cspmF5
         1xNOMGbQ3nnjb4R2PUPxwK/j4Nx7QXD+e0IGWb/QzHID3FbCWpO3vQzfZ9fRwr0WjzTe
         IKE/HLPEe7omjzs4mDRrXvPwRSh2ThJ72NrPMqQAkhjsxY71NVIiIaIRq0ZZdm1Kz6a4
         2DeGGU07QZQTFJGdNll9hKYCV5NZ2JBX/ABciP+Gr6FKY+yUac68HN2ik8TMjjNh/mCf
         N+Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661289; x=1798266089;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nrjzmQ7DDHOam+I7aJ/oyikdsupTrHiY8Fbw+2HKl7M=;
        b=Aid5SXRk2ESMGyWKcRMbLDJZnQ40AUtthRUvpvK9BkuoAz/3/vsnd2StN2/v4vGDd7
         WBu++Cghj0tUO3DD4W4MViKzBBnXQ2jh+KYZF1pEx1mpahwa0Av8qqhtN0ykT+TlxyfF
         s9XCjicllZBayB+c2Z0SjoGvSjm2si/545n/vnhRLAEPxeGODZQxUk3TsXml2DnU+uSC
         k76eObNISLD2h8SDokvBFl5hRQ1Vc3YvsPjJhsjCtAnd0cErxzCsnVUPRNX1Dg2O+fvw
         oxIc94VukGK5cXLfkh0kou+ZQEiCTk7t7kcNUGRwbVfzsB4NO1Q02qEBaWkv+a2TBMNo
         B9Lg==
X-Forwarded-Encrypted: i=1; AL+hErGHrc5+wJMVK/IjlG/QGjhiBUhj77SBH/IgQjwAq9HcEUxKc1f1jTjKgfdoqHNlCJkrGMlo2oUOGnI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsKSFSwm4OtwNQvIRWex0k2hGqHvvQ5GWz8eoXxb5y+7L5aKsE
	dEDSnIiE7uYzC8Cya/WpEnXWA0L1QhLZJDGa33nlpq0bCl4vDuIg9sjmIqjdHO19GcwtvyymfON
	jnJSa6ox1PYgXEeAvEQ==
X-Received: from pjqz5.prod.google.com ([2002:a17:90a:b105:b0:3b8:1f3f:8e02])
 (user=rdbabiera job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4d86:b0:3a0:7261:d58e with SMTP id 98e67ed59e1d1-3b9b68ffec9mr662898a91.22.1797661288774;
 Fri, 18 Dec 2026 22:21:28 -0800 (PST)
Date: Sat, 19 Dec 2026 06:21:19 +0000
In-Reply-To: <20261219062115.3928958-9-rdbabiera@google.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261219062115.3928958-9-rdbabiera@google.com>
X-Developer-Key: i=rdbabiera@google.com; a=openpgp; fpr=0B74D21BCA57BD40083A73A0DB00FC8CD80B20A1
X-Developer-Signature: v=1; a=openpgp-sha256; l=1684; i=rdbabiera@google.com;
 h=from:subject; bh=Fe1jALnSYsj9J1GgsQr6wMpgTcXi5eigUsxMRCFtkxA=;
 b=owGbwMvMwCV2m+FPzw1uhYWMp9WSGLLVlGJifgrZLDlZVVHYt1KETcTu8Ae7i8EBjKwC/p+WS
 25581e+o5SFQYyLQVZMkYW75JL0qfC9DhxWxQtg5rAygQxh4OIUgIlM9GFkeFN3M+Vryb4+TUmT
 IKEn0p3/dQ73Pn5We+zdGtcj/yf6H2VkeO4VLHvN3cPj3SUmsaL9oVdf7N/QxLRv8kdD6aob232 esQMA
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219062115.3928958-12-rdbabiera@google.com>
Subject: [PATCH 3/7] usb: dwc3: host: Forward the xhci reset hooks to the glue
From: RD Babiera <rdbabiera@google.com>
To: gregkh@linuxfoundation.org, Thinh.Nguyen@synopsys.com, 
	mathias.nyman@intel.com, vkoul@kernel.org, peter.griffin@linaro.org
Cc: andre.draszik@linaro.org, tudor.ambarus@linaro.org, 
	neil.armstrong@linaro.org, mani@kernel.org, badhri@google.com, 
	linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, RD Babiera <rdbabiera@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>

In host mode, xhci resets the controller through USBCMD.HCRST instead
of DCTL.CSFTRST. Forward the xhci-plat reset hooks to the glue soft
reset ops, so the glue sees the same sequence in both modes.

The glue ops run under xhci->lock here. If they take dwc->lock, it
nests inside xhci->lock.

Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Signed-off-by: RD Babiera <rdbabiera@google.com>
---
 drivers/usb/dwc3/host.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/usb/dwc3/host.c b/drivers/usb/dwc3/host.c
index 8c38b1119198..4c8aad3c8304 100644
--- a/drivers/usb/dwc3/host.c
+++ b/drivers/usb/dwc3/host.c
@@ -86,9 +86,32 @@ static int dwc3_xhci_resume_quirk(struct usb_hcd *hcd)
 	return 0;
 }
 
+static struct dwc3 *dwc3_xhci_plat_to_dwc(struct usb_hcd *hcd)
+{
+	return dev_get_drvdata(hcd->self.controller->parent);
+}
+
+static void dwc3_xhci_plat_reset_prepare(struct usb_hcd *hcd)
+{
+	dwc3_soft_reset_prepare(dwc3_xhci_plat_to_dwc(hcd));
+}
+
+static void dwc3_xhci_plat_reset_asserted(struct usb_hcd *hcd)
+{
+	dwc3_soft_reset_asserted(dwc3_xhci_plat_to_dwc(hcd));
+}
+
+static void dwc3_xhci_plat_reset_done(struct usb_hcd *hcd)
+{
+	dwc3_soft_reset_done(dwc3_xhci_plat_to_dwc(hcd));
+}
+
 static const struct xhci_plat_priv dwc3_xhci_plat_quirk = {
 	.resume_quirk = dwc3_xhci_resume_quirk,
 	.plat_start = dwc3_xhci_plat_start,
+	.reset_prepare = dwc3_xhci_plat_reset_prepare,
+	.reset_asserted = dwc3_xhci_plat_reset_asserted,
+	.reset_done = dwc3_xhci_plat_reset_done,
 };
 
 static void dwc3_host_fill_xhci_irq_res(struct dwc3 *dwc,
-- 
2.98.0.rc1.299.g237ac43ce3-goog

