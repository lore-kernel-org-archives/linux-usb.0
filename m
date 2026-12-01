Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147992;
	b=1liNg2sMJus1Lw0rtC4j+pFi5K7WnYgFfCzAxoNyuG4Np+o28+tELB7VspytVFcBmy+o
	 XzgtpJ/7X2Uv0wtRfhOZ2EoogNKyjfBxPakgfgawU41Gc2QrlNoAVNlwYk4fkRbJMQRj+
	 CSMPOmBT1j2C1LhsmhNvFdQQVvPSVRoerC+p9pOANNqt45PlHV5QwwjBh8RQbNBtX0rDa
	 cB/BLKJ4lODOwFOxvU9MMwaDEVwD7pRh6dUIuSHyaWlRj4P4OmsbLXfUBicaMQG0YaM+f
	 8s1ymymiIM8X16wJ8ZvVqLRHUOO8NDqLQjRRIfoBrOvzfMn53ZN85oeE41rEva3QE3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=fL+yf8C/POnPHBe/R2UlUnIHn2Lattjj8H8sEUNOyuM=;
	b=n7JYfNeqET6la9Hgno8XwhbAsHv9tg0T2+JRLemVSeS4tslVxaajvOJDHvWu3436o4qu
	 pIFYZ7Og6AZS5xa0wHAFljGKycunSNUpbvd2Jf+3pmmdVDRrUV6UpRZRj2HMXOk58J6Gd
	 pQm25Ni0k6X6zZYvNQQhZFvE0c7kCfR2UQgSi1vQhwMsFnAlB7N2iRiNA4pbIq9p4Wu0w
	 95w7kfe/B5i09wK/T/xGrkEamhclu4kYXDtlHZGBwnKlAHapmtcxpO1YTMvK02WKYHPkH
	 zeZIuedjKA57Pp6heju4u2b4Q9xJauSvXd+CC0hnHTvhxuG2hdTRG0NK26P9X9JCJFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wh35UulE;
	arc=none smtp.remote-ip=209.85.217.41
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com [209.85.217.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E695606A31A
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 17:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E695606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wh35UulE
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-77bf892b496so4292796137.0
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 09:59:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796147991; x=1796752791; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fL+yf8C/POnPHBe/R2UlUnIHn2Lattjj8H8sEUNOyuM=;
        b=wh35UulEXIVUSztpntOexb6xuYaO7aM5WpjMmQYwS7gE9iDo/77csRNbGaIt6J6RPW
         lOd8o+zlPEiXqBYTohrUedHhHr6hvvYseSyWQYki7DG3AKMzqRe+GQY02mBv9NQ/j9cB
         BJFAcO2C09AC6mE4ZQy1J2gI1/Xrw1BOUJ/NPjdgSpeCNzL7wJa37WR+nmCCy+uL+Ze4
         P1mHcOn8n8UPV09pRooXWfDyXp+BmgB+jsdxFKWWe/ZgwpaTejUPVKRaCoW8eLif6eWn
         6vXOLlj6cat6KafS30WLSzCbwGvOw1Q6cJ1RAPF5CJ68DgA4og7sXV5GxcO774OSaHJv
         waPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796147991; x=1796752791;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fL+yf8C/POnPHBe/R2UlUnIHn2Lattjj8H8sEUNOyuM=;
        b=DHAv1a6r8vc3LrTzAYw+eqnNAShLgipNx0remw+Z9c6yJKiywWICZuGdbptmjBju4Y
         F8ZKoWexrZXnBPidGB7X/4dST1cdeavD5vaqAqr1MDe08OkCnWPIWWPvNpeKxsMAgYPK
         fyz/LRtG9pRAwmts553aRhBSvEWRpojU5a9bwZiNTyCUT2G4nLRq2Zdm4d4VaAqcHg6E
         JOOlPn4EeMJgzQtbwA/++1yQSSnAgecvaiWwE7GqDMynNcH+HqOcR4s+zY65XDVYYlu7
         jR9yZGyixUijPff/1FFaXAgVB4gB/go5ex2AkNWEUgp10yp0diGMGOfMBk7JH7jDNN2f
         tO+Q==
X-Gm-Message-State: APuU4Z+FkXVcJmIpw49n1QKr5JM/9gOC+TqMZKOMNid9Ac22xzg9l0wK
	MCKaTEA5rDDGgY9NZp0H7nVpZgSl8ZBi9i99k07BG64/zr0bNPZEwWX+e5mvgyTpwPs=
X-Gm-Gg: AZFdTZfWcKSsc5e7orWObV3Oy2wCVcXCB2U5bnkS0eLer2jPkjqbQlqiNGAtyHeMrCz
	gQITn+Sy9O3tU03l4cj9MHfz9UiPnDup+q00Y8mw59ZqVOsKG20EGgqtC3//R0pWaeRJJm5GnXV
	bXnMG60AdQOkDXIsN8SNBx6KLL5B5SUYSK+5hUpohMNyJVTvE/ppBaLm/x5wKk8L2NXjEZOrXmU
	Daetgl2W/h0em7alN2BeIKXATHseeIS8SGoXyQoHLS8KFHK02hPaBMJ19ymnVCgYBLe4DO+Va2o
	ZO1mTrMD9zfF/AjXiZPBumX5QZwASsSHq5KF4ge06vrv1/P69F6haQc4z1UuNZrvpNfdDMGT2eZ
	Wj3M1Pqtc6y21kWkexWTjEGHEMqlHIr3kuBpaS3zHrnlat9RtDSpFL2bTHnjKoPuc8xTv4Jfb6h
	9zftjCKWp2jKkq5q1XRyk0Ws/sb/DOjU7v8YpzJ3oDR7PGR0z2P6kJ85cOfr/LxIftdncYtwHaq
	knCTFJWoBJVztTWiFEHms7/KFvtnaRLkdZ1SnYsVnbe7IZkesimUVySftxtG3cWOtoou+VWGEsi
	lXvXeoQyB/72JlF9DYutl6SP9hZPtGPU85u4jhgWIzrVzIgA/exrqrSws3Jm6O5MQg==
X-Received: by 2002:a05:6102:448b:b0:7d2:cb94:b177 with SMTP id ada2fe7eead31-7d73957a1ffmr23904239137.17.1796147991389;
        Tue, 01 Dec 2026 09:59:51 -0800 (PST)
Received: from [192.168.1.11] ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99ef5ab0a98sm4265758241.0.2026.12.01.09.59.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:59:51 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Mathias Nyman <mathias.nyman@intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
 Munique Feitoza <muniquefeitoz4@gmail.com>
Subject:
 [PATCH] xhci: pci: Reset AMD 500-series (0x43ec) xHCI controller on resume
Date: Tue, 01 Dec 2026 14:59:47 -0300
Message-ID: <179614798712.33165.6390246372882963885@gmail.com>
X-Mailer: git-send-email 2.56.1
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On an AMD A520 chipset USB 3.1 xHCI controller (1022:43ec, subsystem
1b21:1142), resuming from s2idle fails Controller Restore State (CMD_CRS)
with USBSTS 0x411 (STS_SRE | STS_HALT), forcing a controller
reinitialization:

  xhci_hcd 0000:02:00.0: xHC error in resume, USBSTS 0x411, Reinit

Add XHCI_RESET_ON_RESUME for PCI_DEVICE_ID_AMD_500_SERIES_XHCI (0x43ec)
so xhci_resume() performs a clean host controller reset directly instead
of failing CMD_CRS first.

Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/usb/host/xhci-pci.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/usb/host/xhci-pci.c b/drivers/usb/host/xhci-pci.c
index e278db940a5834..bde0ef21c055ab 100644
--- a/drivers/usb/host/xhci-pci.c
+++ b/drivers/usb/host/xhci-pci.c
@@ -88,6 +88,7 @@
 #define PCI_DEVICE_ID_AMD_PROMONTORYA_3			0x43ba
 #define PCI_DEVICE_ID_AMD_PROMONTORYA_2			0x43bb
 #define PCI_DEVICE_ID_AMD_PROMONTORYA_1			0x43bc
+#define PCI_DEVICE_ID_AMD_500_SERIES_XHCI		0x43ec
 
 #define PCI_DEVICE_ID_ATI_NAVI10_7316_XHCI		0x7316
 
@@ -335,6 +336,10 @@ static void xhci_pci_quirks(struct device *dev, struct xhci_hcd *xhci)
 	if (pdev->vendor == PCI_VENDOR_ID_AMD && pdev->device == 0x43f7)
 		xhci->quirks |= XHCI_DEFAULT_PM_RUNTIME_ALLOW;
 
+	if (pdev->vendor == PCI_VENDOR_ID_AMD &&
+	    pdev->device == PCI_DEVICE_ID_AMD_500_SERIES_XHCI)
+		xhci->quirks |= XHCI_RESET_ON_RESUME;
+
 	if ((pdev->vendor == PCI_VENDOR_ID_AMD) &&
 		((pdev->device == PCI_DEVICE_ID_AMD_PROMONTORYA_4) ||
 		(pdev->device == PCI_DEVICE_ID_AMD_PROMONTORYA_3) ||
-- 
2.56.1

