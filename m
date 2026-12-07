Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664018;
	b=A+Hp2UC6+PzpnvCakkkR7/5RaXr1gSdUXFXAw+w4IulQaQi75PLJNB4r23h0wgfjXES5
	 1J7IcHE/LBc0lAj8yj0ogYSF0qzS/DSI/GQCv1vrl6qDZc9LfIcZ9ydE2rLZ6S4e7snq4
	 pFt7smiV9DJlwlvGRdzTGUawt4V64uN6WFLwNuj+ikKh+qtAYbIDXOs0llAXPDdoA87i/
	 vQEzTw23PJ6XskK6iOwLk9BxhOAWVOiyNxJS1Y5C7DEiEtEAfvac+6W/ZaiwLmUi15jWX
	 SiNCaypG5ZsEpRf1DnWJ1lu9ODZYrZjgJM/vwzg2EAUOGM2dE7ISlD7e7BrF4XNsNqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ovLWpbbzzpPfGLdrtN3PbU+GdyJSfsGQIHizv3Uv4cg=;
	b=H3TSufuFcXxLwfhLVuTntPGsLgJjf6KWQoFOlNHaQ+Mii7TnATbGKFVGkgPlGA2s08ah
	 rZBnXry0/ZBNR9Ih5QmA8CBzPMA7vfWn3mX9pTOrMRHJ6XYt3rTlt6E51npw7GZWC9/Qp
	 GOwOkm1jQb9VJosqxCr/UhGOo0UYYoRPf07qde9hJyd3rLHX7uDwqWIcEqrS3LBm4OAQ3
	 tfikd6CLKoncTGOmG97DKW+iIprPEdcGzYEBFJb5Ua0aV5HwTerKIOwjMzBIwZJlXkDMb
	 GAaH1ilL+3aJEPjgpf2XJWfLPZ8LAElO9adWboRGRC45O8HNZ1xtvBfzyJ0Po9zkcOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pFu6E5hJ;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0855C606A334
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 17:20:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0855C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pFu6E5hJ
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f04bea9a93so34266755ad.3
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 09:20:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796664015; x=1797268815; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ovLWpbbzzpPfGLdrtN3PbU+GdyJSfsGQIHizv3Uv4cg=;
        b=pFu6E5hJmgaeK993Qh0dqHfONlw0Bfwv5zIqdgLFmBFUMwGpDi3O9dydNMKj723u9D
         H9+N0Q55SRjQzwangk3hMN0atPi4oQYBe6bQnT5cbdQvhj775X0yLDnQjRkLXICezIh+
         lvzVDOfGlv5jYK9QfxT+qzgBitdE4FvnYFpunHRERdlAsh38Zz5yf7P+AgtexxqCKY4V
         Qh8MrESRYuWMJaMC04Dpt1NRaaTB+w/X2kXu9w3xlVtBqsmEd9c21+AyRo3PXZ8tL3Qx
         B8UAiIShvGHEToUzUCCOvbnCJRYoq+udpkZE4LlFS439y2tVcPcDJMqsOpIh3oE1zJuk
         TU/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664015; x=1797268815;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ovLWpbbzzpPfGLdrtN3PbU+GdyJSfsGQIHizv3Uv4cg=;
        b=JJnDmxQS87XBK136Qobsy5JRFysYaoAwF/OhtKhcZ4IFppstJfwvZrozr1BukrdtjZ
         XVKCPJTtAHnpvRDpICFdCUV0YDJUo/0SFew2emT/mHYm013k9FM6vIpozlo9ix8NOFPa
         hb8fHUDhL8jbAj2TL4wxvDyLPdgPbFTz6O+MJE7p3BG2s5tovS5HurrhglZIDUtNOiYn
         PpQ/An/LOVDhozqnvd9ZgAYJWoZk+G60x5+liinG6g1Cjc+2lfd3K5706l/j/QWZkkjm
         gVj2pTgI68SQYe+Xr7AMWmYJNN2PDdAs08X4id7vjTJIOzFTe+evgGAKhekfiExciPHU
         WMZQ==
X-Forwarded-Encrypted: i=1; AL+hErEtzdys4q+o/SzZy4vqwBuUhR00KXYv25Fl5jrAJ1Ypyc0u4HXdloZDDRgrvndxZkcNGYF5Y8ujm/4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGL/gPubtX2mb5CNSymA0jDK0qcIIncoPdXpdhLJqn9SXe1WOvp
	TiTPKVgI/ptDSDOeFuzqnBDCnfLTkUQyaMYMmNUfGJy+8QIhO0l/7TWz
X-Gm-Gg: AZFdTZd+taIMpKc7nUU8n2HTgAsXckUyDfSfXbWzNxet7CJdbYgaoeMwngRqV6TEqKX
	A0MxNmSJYw2/o8lmRXrq1tLrCBn2rNDIOI2KBtPtLsfzOt/mwCSbIzczqLugkW08gLj5onxROLh
	M6PXds0k1DdMHkvC1hi1J9dYzz/gyVacFhsujpyCS6Lr5fIsqli3t7ni3DAYCFjGQquH699sdj/
	0CGTKYKirEsloemunujmVfc8R/tqVFE58nNEfEGeG4ygQUqxRYOFMB29+3g5PDalMYFwPLd5c0K
	i+Ae5q5aQzlADjoDxaezHbOuC5rlITyI13oKJAw1+0fQnZWecYCWyBAi7PsDotO908PG0iqScov
	vMC3xvLiyYkRQwyw2OL1B7lpV9+y3CTLc7GzPkzXESudVB2sKKK6LpHxUSFrpS5Aslgl4FD7/1u
	Xd+QMm9F+JM68DI1UFglBVhd+IhBZkJXj8cVGOgZB8VYNC7VjQ28qetsIbOJwL34UnwWHOmTxmv
	HeZrm6I9wUNM+qyKBxk1UPsWY2pfMuOl3X8fzRZLanaxyhqw4RIZDycp0OimjQgqqeD+lGODudk
	heD94cPzqRtUDsP60cYkfRz/troIpP1IazWmQiOQKDJA1wLyMI+LClptofuBkB7cGG04lhvkS86
	sKXZgCFDImsK65Q4DkB9PDFUnv4R9KR71XLE147srJ0U=
X-Received: by 2002:a17:902:e80d:b0:2ed:916:2a98 with SMTP id d9443c01a7336-2f1ba1dcd50mr122040445ad.45.1796664015224;
        Mon, 07 Dec 2026 09:20:15 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-592e-19d3-d0b1-8e30-d4e5.dynamic-ip6.hinet.net. [2001:b011:2005:592e:19d3:d0b1:8e30:d4e5])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c186sm53300535ad.31.2026.12.07.09.20.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:20:14 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org
Subject: [PATCH] usb: xhci: Fix runtime PM usage counter leak in port bandwidth debugfs
Date: Tue,  8 Dec 2026 01:20:10 +0800
Message-Id: <20261207172010.59643-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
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

pm_runtime_get_sync() increments the usage counter even when it fails,
and the error path here does not drop it. Use pm_runtime_resume_and_get()
instead, which leaves the counter unchanged on failure.

Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
Found with a Coccinelle script that checks runtime PM get/put balance on
error paths. The patch was prepared with the help of an AI coding
assistant (Claude).

 drivers/usb/host/xhci-debugfs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/host/xhci-debugfs.c b/drivers/usb/host/xhci-debugfs.c
index 2aa01d99f23df..1fe8387882f64 100644
--- a/drivers/usb/host/xhci-debugfs.c
+++ b/drivers/usb/host/xhci-debugfs.c
@@ -679,7 +679,7 @@ static int xhci_port_bw_show(struct xhci_hcd *xhci, u8 dev_speed,
 	struct usb_hcd			*hcd = xhci_to_hcd(xhci);
 	struct device			*dev = hcd->self.controller;
 
-	ret = pm_runtime_get_sync(dev);
+	ret = pm_runtime_resume_and_get(dev);
 	if (ret < 0)
 		return ret;
 
-- 
2.34.1

