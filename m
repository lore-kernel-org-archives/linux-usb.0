Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350722;
	b=ZaQfTPR5y+GOPsEQx4M5f0blw5ixUq5S+K71XOpvVMZDyBkhKOl4FScPMkS+6vYZY7B7
	 MjLB8DT1u0SPsQnWI7CaKvXvBmmKxqSo0dmG03g0BjjwUw+t5c3tMgpFfBQt+ZMvzlzDE
	 lkT7VaaOMLi0ee8mc2ht6M0dNNjSNgM6FYaMpYDlhigvEeLudSzZFJDfo55YGEUxhklId
	 F5USBQqesItzS9CagrBvYRlSX2zslvw7p5PJGDXaJbRZX5U7DOHcM95UcAvUKPE3eVYjZ
	 hPI/C/HzszW16uPO3f6GKEogG24FZY9wyixG6NMGOfbT2hEKYAV7kWi4MGPIQyX8kPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350722;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=ukxOD9rG2M/ILrR5oZptBbV3SZu9XUDBX8kLqAxIXT4=;
	b=KISag/MsQHuInZI4qK7jUwFMsOucusi19BrmmSdl45CmhmZMyhnArEPPvHngalkVKIRE
	 fzd3dHBzN+vC7eOk8zt6LivH6Kkyc5z8P0RW8c6r7TCYsH1h6KVkbWh2qZetXX7K4uzNf
	 HyH3mJKAnnlaOCLeN8E3/kDZxrhD3VOpIa2yw7zDyfFY/kbbyNFhjbgocHdlw23ubO6n8
	 NACDc12KEKRoYHuC2Qw+/bnb7ZMZqp64edIKKSi61FzlWzbh0CpMS/FnIYa2HZ9r3giF9
	 MXJxuLYcZ+9tLyIbUSkYER9yadmoK575bNUCqwMgD1oe1VwJaFKWDsH24G1k/zkpPww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RCFWvGYh;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6EBE606A333
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 02:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6EBE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RCFWvGYh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=uk
	xOD9rG2M/ILrR5oZptBbV3SZu9XUDBX8kLqAxIXT4=; b=RCFWvGYh/UZGoPTRVr
	cpCdqhuVNBcNtdXdsrC3Ip70OBlLf/8vxL7aZ50QlyJneSWN7X7b/uo2f1GMguqH
	ndy6T6kvfW+Mo4J2kCBfcG1Ph/jlaPdLVIqnV3TbnVRpnML8sEWbvFOhjx8VJm5P
	bq6UqADkSzatp1Qh6U0VhzhTc=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD371fZIhJr7pazMQ--.32873S2;
	Fri, 04 Dec 2026 10:18:02 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>,
	Rikard Falkeborn <rikard.falkeborn@gmail.com>,
	Oliver Neukum <oneukum@suse.com>
Subject: [PATCH] USB: cdc-wdm: use IS_REACHABLE(CONFIG_WWAN) for WWAN integration
Date: Fri,  4 Dec 2026 10:17:59 +0800
Message-ID: <179635067938.74470.13828888520339747814@163.com>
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
X-CM-TRANSID:_____wD371fZIhJr7pazMQ--.32873S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZFy3tF1kKr1rCw1kWFyUZFb_yoW8Aw1rpF
	s5KrW8Cw4xGFWrJ347AF13ua4fuws3Wa42qry7Gw10vFyrZrWY9anrKa4FqryDJr1xGw4S
	vFW0yw1qqFW8CrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRySoPUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7Rse5msSItv8NwAA3F

A modular CDC WDM driver skips its WWAN port integration when the WWAN
core is also a module. Both components are linkable in that combination.

Use IS_REACHABLE so known port types can register with WWAN. Keep the
checks for unknown types and unsuccessful registration.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 89212e160b81 ("net: wwan: Fix WWAN config symbols")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The earlier IS_ENABLED proposal did not distinguish a built-in WDM
consumer from a module-only WWAN provider. The subsequent fix changed
the symbol name, but a test for the built-in form still excludes WWAN=m.
https://lore.kernel.org/r/20210929132143.36822-2-rikard.falkeborn@gmail.com

The patch was prepared with Gemini and revised with Codex assistance
(Assisted-by: gpt 5).

Built cdc-wdm.o on x86-64 with GCC 11.4 and W=1. With USB_WDM=m and
WWAN=m the WWAN port creation reference was absent before and present
after the fix. With USB_WDM=y and WWAN=m it remained absent. No modem
was exercised.

 drivers/usb/class/cdc-wdm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/class/cdc-wdm.c b/drivers/usb/class/cdc-wdm.c
index 7556c0dac908a5c2e63eaaa03411579a660f242a..e0b881cb0fc7c599dc7cf3c82c5d13da17ef362f 100644
--- a/drivers/usb/class/cdc-wdm.c
+++ b/drivers/usb/class/cdc-wdm.c
@@ -822,7 +822,7 @@ static struct usb_class_driver wdm_class = {
 };
 
 /* --- WWAN framework integration --- */
-#ifdef CONFIG_WWAN
+#if IS_REACHABLE(CONFIG_WWAN)
 static int wdm_wwan_port_start(struct wwan_port *port)
 {
 	struct wdm_device *desc = wwan_port_get_drvdata(port);

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

