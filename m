Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802624;
	b=s6Lsq7G6pGlHOf1ikcn0yqeTOaGO648PIPe8TDdwZrt/AU1Ve5JB/DSo5V0Hl4LtZmG7
	 6nQ2+tekkBA59SLCuxOVL7Ariglf/1rJVhNdDanBr6zBKTBzmB5OeTJoCWCtqdpUsCGZh
	 sxnsJ85SBlZ10xYyBC0WlOxkPpVEwaHJYHMLgQUooFBjINGacykeXT1loUg1D86AkG7Vt
	 trCph8v2voERynCIqG9jmm0PZrjfUswrpe2dqVmkp5/6rMx3OLiNgXHLO3Eqr1LATHC57
	 Rhp9u+WIXbHkp5w+vzZiHtE/9rw1D1Jjadc/2qCS49xuO1Wz1Sak14O9mppyTW6SZxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JQifGiZyQ1woBIWi1665Hpmg3MX2ULHo7KHk6dWKMKg=;
	b=frBQuZGZ/oVhs23mKyr2uOni9IETHR0ANRSrAsHeHm8nUDSapXgEMmcSbDW9N9hNEP/J
	 SJxSMnlISuaQh+xO0s69/6BHdagCx5Z9QujNGg7LITyynedSEZXH9jeop77OtgWPTUsBi
	 XNcBF5n0vOBRIFUqxoenZN+K7AqfovaVEBZYRwCDM8W5qEkh3czokEFvXogVm5b//1WNL
	 P68eYJwyX/Ih+4xkaTWFtz7yxu0h8BbPoMjBXm0AsQ6c8kvFjV6aA11U5Qz3f4dR01Ool
	 CnydTWnh+S2zFNgwYEZXc25qYdrJhxBC6jQgHnXg979os9kuVpX/sui77UtlaKkcTmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="z5YVc/Li";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C5E2606A32D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 07:50:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C5E2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z5YVc/Li
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33fb4680717so1421114eec.1
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 23:50:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796802624; x=1797407424; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JQifGiZyQ1woBIWi1665Hpmg3MX2ULHo7KHk6dWKMKg=;
        b=z5YVc/LibTfbyDbz/OHCoiK5MUcXqeTi7lCoDXUAsj7ZezkRr+IQsdBgKurX2243g/
         VFCoZinb1foqiem5QtyK8YneCE6dWgkbo1Qaw9pnyeg/YS9VB03tE64GKdEQ3uuIhsoB
         qE+36ScdIebnvgEREvN7vJCwtzyA/6teG+UBdfH11TDUP0bTj2fjcwAPixyti27X+XKm
         ofxDpZBCeKNNevzFX8Lg5owNWEL05Q01dxX3ga6w9WWPzwrwRMe60LO0v56RRvRV97Dq
         tM9CO16kHMJdWf0AK/X/36SQhlXzTsF32qnhsndRvaWwt2+uu77sSsvVw+wKkyvmA4WR
         D5Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802624; x=1797407424;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JQifGiZyQ1woBIWi1665Hpmg3MX2ULHo7KHk6dWKMKg=;
        b=fDIRWaJ+33oPhPo8Ohgt1M/a7IOlE3ey+2OHvs5jD+1MBjVK28W0Nzcv6VfYc/gQbo
         Z0QReON0Dq+sPlxsWVAyr2P789q9J7eqg28R/a2UEJx29jGRJRTJMA1Ql+kuCsahH6Nr
         Yv3NNFspqYX832nFgQhhKT2zSquGvHOsKsEmX9YuUCAS/ewY+ZPJg6oVWGL+pIq11BEH
         dNqiAOAEFb68EwqfKALtum08O2r8ZjL8aV86VxJh1442J4WTIj5Nemu+yB2QxO8h/c9H
         vSJOSBLrmJsT0OPozyAJDf/fx6kPnpNQp9LM/1OdozNKaHmp+OkJBHEpKv8hr6JRgIT4
         XPTg==
X-Forwarded-Encrypted: i=1; AL+hErFWMAB6tqdr40l5avXhyLFWsRHL2Ps/5UBx1HJ7MSf1u5OJIBGMiaUbDMEJ8LpPNi2Q2qLK47FY1IU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHp2lx8VB20GsScGkRWE989801A8VOfW3t+S1AfWJEpqE0K4HIy
	SUTGPhQDcVGSt4qebNoFLvX5wa2vZINvUrOgotRfQXTelIPRq8RlW/IJ
X-Gm-Gg: AZFdTZcXV4VnbIu7NEF9OfE7N5Y5ILaXpaPkHm4bDUtMFYx3oBQzMcQ98MHncEyQGZ2
	9Ut9QUSe1St8jZQYXO11w/R+DoGEuj6sFtvBwTyW81ek/xrTmdii5owoTS2JPbu3hwj/Qtg9wug
	CqMf7vhAVnar2RzJ7IWPrQlpwZS4ElHbytUAw5drha5/+CkfBNLuYWPK7XdKuafRMXX0bdRNCZS
	kQDWTS4DQai48iiE+7XRt6PGm58uyTgKGWyWQkdHWU52MjQQ8tWr7j2LNbKhHIT8j+UPsMWSxjq
	ODwL7lRMH6SXZA3aLpRQ615M1nfc1D54wCLEQyVq4g5ZcEDiox99j0sTqCv7NIFlDNVGxRVBJ4P
	nSMnkPT6R7Ngw+k4pEoA+kKLOXtxwHJ+wOQ0AZbbVRT3NF5KFiAAlE0Zm9QLUrxW2Jw1BDZgCu7
	nfGiH5wYdTCfXUf6qoUr35sJeM28YMP7A4CPX8MBYvoDbaqc8NxAXqbbMIgp0ueQc5TeWD+dCFN
	Vft+6LcLNkVUbA2gsXutuyhhO6YZhIBLSZE4YgulOGN/DVtB2M9PW8oaRng+a/nEPFYrDxc18ls
	WmLW7JUfay8cJtVtKqAJl/D2+vctLqHdQbHY3Sz3Z5HRs0hspAIkXsuC8eybtHwTmrMHMrMtQgE
	4gVE=
X-Received: by 2002:a05:7300:de46:b0:386:b3aa:77f0 with SMTP id 5a478bee46e88-389bc344b14mr1914481eec.18.1796802623487;
        Tue, 08 Dec 2026 23:50:23 -0800 (PST)
Received: from stephen.localdomain (li333-194.members.linode.com. [96.126.100.194])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befeb416sm6935912eec.29.2026.12.08.23.50.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:50:23 -0800 (PST)
From: Stephen Eta Zhou <stephen.eta.zhou@gmail.com>
To: Thinh.Nguyen@synopsys.com
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org
Subject: [PATCH] usb: dwc3: gadget: Check for EP0 enable failures
Date: Wed,  9 Dec 2026 15:50:05 +0800
Message-ID: <20261209075005.1597795-1-stephen.eta.zhou@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Occasionally, EP0 initialization may fail, but the subsequent process does
not check whether the EP0 OUT and EP0 IN endpoints are actually enabled in
the DALEPENA register.  As a result, the DWC3 controller may still enter
the running state even though EP0 is not properly enabled, preventing the
host from completing USB enumeration.  In some cases, retrying the soft
connect can successfully initialize the endpoints.

This change adds an error check to abort the process and return the error
to the upper layer if EP0 initialization fails, allowing the upper layer
to take further recovery measures.

Fixes: a1383b3537a7 ("usb: dwc3: gadget: Restart DWC3 gadget when enabling pullup")
Signed-off-by: Stephen Eta Zhou <stephen.eta.zhou@gmail.com>
---
 drivers/usb/dwc3/gadget.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
index c7d82a2550f5..1d2df8808c80 100644
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -2843,7 +2843,16 @@ static int dwc3_gadget_soft_connect(struct dwc3 *dwc)
 		return ret;
 
 	dwc3_event_buffers_setup(dwc);
-	__dwc3_gadget_start(dwc);
+
+	/*
+	 * The controller can leave the halted state with EP0 still disabled.
+	 * Propagate the setup error before setting Run/Stop, as the host
+	 * cannot enumerate the device without EP0.
+	 */
+	ret = __dwc3_gadget_start(dwc);
+	if (ret)
+		return ret;
+
 	return dwc3_gadget_run_stop(dwc, true);
 }
 
