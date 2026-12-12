Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084406;
	b=ZtdQ9HzH6oW5WKNE5zZezhiVaOWwhbrPiSuJPEVjwhu2Z4clwB0d+B7cRuAhcuBjUNTJ
	 sSQfhjCw5vTqlj7SiW9q3h50PEYV6B2pkBKolQ2Gz8dQjl7aCE+XUF0fPUfr6vtDWPXUo
	 MxBIzoFDSrlYkUU4TE1aFkD3NoojuWkv+JRK/00rkf2MxgUCMyB4qflecb6Qysy9PQv9N
	 S+OqvE2U3wnKcy81a0E5GfK3YSssx1ABitOJXBh0IP0/i1Hswi8YpdE2SCEmO8cI39Qd1
	 L2pAt3f6ZpBDr1NqMn+tPFx4aO72AlG3qMyGw5LifJoXmLUK8xQx7BW2Y7t8cf+IH3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084406;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=S1i+ZguvPWaXwbzreBkesmvhknxzQ3PJrpVIPl1HtLU=;
	b=Xfz9yNm1RKZGep7Y7+E0W9rZnd1BPY5/xJ0ZNk/BiZx/GMk6Wxwm2G3cmOdNOhFE07Gx
	 p4B1NtmJUrpce1rIwqVXKaEJDD6CNOj3CXs1nbvsl3oP2ecHsPk5n3Vcx6XoEg+uOtoR/
	 smvpvUi8Z4Sj1R7+kEoVtzuxyaNh9grXOUZfNiSD/AuBuPvKsmxqdTQbrZRknbIat4dk5
	 7vaGPBBfPYb7siEmgiczYJKAXfLqd73oqEl8uv4TN1cD/Kxq0HOF1W1htq6ZSWFl62xMD
	 TxsofqZPfekR4mOh9XHevx0dAKxcYjlmuGIaJV+XVHU5/rBA6JZ6wYjvFGCQOar3w+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=kGS45VlC;
	arc=none smtp.remote-ip=220.197.31.9
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33762606A31A;
	Sat, 12 Dec 2026 14:06:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33762606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=kGS45VlC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=S1
	i+ZguvPWaXwbzreBkesmvhknxzQ3PJrpVIPl1HtLU=; b=kGS45VlCNXjIKiaTzp
	bVoIG70oDj3hyskZXsl9D0SAk9QlGQP0/yLIASkoUK5Wq/NC4Nc0jotlh9s03Dj8
	l/XM/iz6N9UPDdAwKM7RgmMqF+kO2zVSfZUCEu7DgeLf9qz91HZRAiTjlTHNA1Mi
	j46MwqAhlaylj1y/wpVghOMWU=
Received: from pbo.. (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PykvCgDnL8W7VB1rnpzgFA--.53344S2;
	Sat, 12 Dec 2026 22:05:48 +0800 (CST)
From: Zizhen Liu <pointerliu@126.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: linux-usb@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net] net: usb: sr9800: reject endpoints with maxpacket <= 1 to avoid divide-by-zero
Date: Sat, 12 Dec 2026 22:05:47 +0800
Message-Id: <20261212140547.1554861-1-pointerliu@126.com>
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
X-CM-TRANSID:PykvCgDnL8W7VB1rnpzgFA--.53344S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ur15trWDGF13KrykKF4xtFb_yoW8Aw4rpF
	Z3CFZYyr4UAryxW3yFqw48u34Yva18GryYkFyfZ34IvF13Ar1Fk3WFga43KFy2krZ3Ka47
	twsrtr1Uu398W3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UM5l8UUUUU=
X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBlhxm7WsdVLyE+gAA3h

sr9800 requires the bulk OUT endpoint maximum packet size to be at least
2 bytes because sr_tx_fixup() computes padding modulo (dev->maxpacket - 1).

Currently, usbnet_probe() only rejects bulk endpoints with maxpacket == 0,
and sr9800_bind() performs no lower-bound check on the bulk OUT endpoint
packet size. A malformed or emulated USB device advertising
wMaxPacketSize == 1 passes probe and triggers a divide-by-zero error
(#DE) in sr_tx_fixup() on the first transmitted frame.

Reject bulk OUT endpoints with usb_maxpacket() <= 1 with -ENODEV in
sr9800_bind(), and add a defensive guard in sr_tx_fixup().

Discovered by an LLM-driven Linux kernel vulnerability discovery tool
developed for academic research, and verified in QEMU on mainline v7.4-rc6.

Fixes: 19a38d8e0aa3 ("USB2NET : SR9800 : One chip USB2.0 USB2NET SR9800 Device Driver Support")
Cc: stable@vger.kernel.org
Zizhen Liu <pointerliu@126.com>
---
 drivers/net/usb/sr9800.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/net/usb/sr9800.c b/drivers/net/usb/sr9800.c
index 6fd33a5b2279..86ae38adc0ea 100644
--- a/drivers/net/usb/sr9800.c
+++ b/drivers/net/usb/sr9800.c
@@ -117,6 +117,11 @@ static struct sk_buff *sr_tx_fixup(struct usbnet *dev, struct sk_buff *skb,
 	int padlen;
 	void *ptr;
 
+	if (unlikely(dev->maxpacket <= 1)) {
+		dev_kfree_skb_any(skb);
+		return NULL;
+	}
+
 	padlen = ((skb->len + 4) % (dev->maxpacket - 1)) ? 0 : 4;
 
 	if ((!skb_cloned(skb)) && ((headroom + tailroom) >= (4 + padlen))) {
@@ -718,6 +723,11 @@ static int sr9800_bind(struct usbnet *dev, struct usb_interface *intf)
 	if (ret)
 		goto out;
 
+	if (usb_maxpacket(dev->udev, dev->out) <= 1) {
+		ret = -ENODEV;
+		goto out;
+	}
+
 	/* LED Setting Rule :
 	 * AABB:CCDD
 	 * AA : MFA0(LED0)
-- 
2.43.0

