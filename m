Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796349798;
	b=wZr7szuzBvCxKei9KExf3b6RD/oNLByzSRrsNrDD/FsR5tQUX+dXRNKMv9nf0eLQ+UhQ
	 8FjYfNTfMcEiRf9SjPXKLHkPqVGJw95d02xmvc4dYEd7wDq7D2z14OOPTu+VPuAfyzajr
	 yf1pgYkJW+NdRd3h9uYNrXwmpTlJs3wm6LZ6hh2b2SZnxGRGTsSc/EaPqlK2iXcJVDp/4
	 8k5o8dGl6tvLe3o598xlApMMxrtyYWxXJ/Fy7IW2gh6Q+9GuySDgc53kjVDUZt4B3jyRo
	 uu9ILYuwqC3E451vGAp6scCXkzEkKizk/RfkoKxwvAOciNAw+w5H8WEV1Sz0dVjKS+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349798;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=0rM/Mxvsy+VlFNY4J781oLE+l6FQQPiiDzc3VqpE9zI=;
	b=oJ1S5z0cUvl4z/VuSsL9jgr/KF3uf/ttYROStALT6nH2bz5HISOTnZTSZgneyfgjKt5e
	 DypOqlYMzoRGMvDDNYlMKRa9xThm8vR+XfRZsE3zzMD9hxtzaPXx7BP0tZpPQFN8/QJej
	 IiHxQwA2eaA6Y0J3v1YCCMN6wCo9JC1pb5B8j89WMTVfvsO2NRNGLbIr1b6QRJ7ks3Fev
	 RBXxybSmfiMGH3crdGYWykPcHx0IcRRQ4u8cLJ6FC++EnkBL7/FB6sA2jFTxDODpsfIPy
	 V3+f4YHaAl7n2EavA6uVF9lMl96rVPDZUsPoeiouoDg9Wb84qvZ1n76n3kZ9OATqVPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="U6/RDxif";
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31029606A32F;
	Fri,  4 Dec 2026 02:03:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31029606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=U6/RDxif
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=0r
	M/Mxvsy+VlFNY4J781oLE+l6FQQPiiDzc3VqpE9zI=; b=U6/RDxifancwgYlu32
	lVhaJ2YjtmgrIIwM79kVcoxqG9oCEurmtsZ4x+Qq+Hzd35k7pzGE3sWjd6XRNz2i
	q+GQ3+CKaXU+FifRXDNISPdvoHw1VHBoEUP73wDYrcOktE7nA12a2MyXmUHuRbue
	WaionaV8HwgO5ufJkzC5jOKlw=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3H6VOHxJrWBW0MQ--.22793S2;
	Fri, 04 Dec 2026 10:02:55 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Alan Stern <stern@rowland.harvard.edu>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Niklas Schnelle <schnelle@linux.ibm.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>
Subject: [PATCH] usb: uhci: fix CONFIG_HAS_IOPORT guard in uhci-hcd.h
Date: Fri,  4 Dec 2026 10:02:53 +0800
Message-ID: <179634977291.74470.11965497793381468974@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:_____wD3H6VOHxJrWBW0MQ--.22793S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tr4kWw1fZF1DuF4DJw15CFg_yoW8Ww4rpF
	WrWF40yr1DKrZIqFZrAFs8X34rWanrJryDt3ZFgryUuF15X3yYgFn0kFWrGasIqw1Iv3y2
	qFWUG39xZrW8Aa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRySoPUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7Q86A2sSH0-1AQAA3G

In a UHCI build supporting both PCI and non-PCI host controllers, the
register-access helper tests HAS_IOPORT instead of CONFIG_HAS_IOPORT.
This prevents selection of the port-I/O path even for a PCI controller
with an I/O base.

Use the actual configuration symbol, as the companion code already does.
Keep MMIO for the non-PCI case.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: dc54ce3e603b ("usb: uhci: handle HAS_IOPORT dependencies")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Built uhci-hcd.o for ARM with Clang 18 and W=1 using the same mixed PCI
and non-PCI configuration before and after the change. The preprocessed
UHCI code gained the runtime PCI I/O-address check. No controller was
exercised.

 drivers/usb/host/uhci-hcd.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/host/uhci-hcd.h b/drivers/usb/host/uhci-hcd.h
index 4326d1f3ca768d02cf241f5c1275a840f504b711..f66bd22638dac06cacc684f5d2f7bcbf0fa5deb3 100644
--- a/drivers/usb/host/uhci-hcd.h
+++ b/drivers/usb/host/uhci-hcd.h
@@ -548,7 +548,7 @@ static inline void uhci_writeb(const struct uhci_hcd *uhci, u8 val, int reg)
 
 #else
 /* Support non-PCI host controllers */
-#if defined(CONFIG_USB_PCI) && defined(HAS_IOPORT)
+#if defined(CONFIG_USB_PCI) && defined(CONFIG_HAS_IOPORT)
 /* Support PCI and non-PCI host controllers */
 #define uhci_has_pci_registers(u)	((u)->io_addr != 0)
 #else

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

