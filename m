Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138219;
	b=PlfNVtQLIPizniv1tjsvYkQES62LRHZY0hai8fK58gr+wuye/s062gYGjNHPEHKrPbyi
	 5cPEccrUG/0qJOxRhQY+aHD5IHFsxuMEAXKMJIJ8GZH7L4lKfZgdwMyOXUtrTu2FD8UFW
	 RdxF3799qfh3gzvLJGIHnMZ+6h+KZvB/w9x61IfS9qZ1WOXsmj8cHjWrIdJrJUFJGtfF+
	 q1NOKHMwuezw0HoOGx+Rktyy+0gUQg0Sl61eA84nRWvZtsTqkJnFZe77BNWSIWwyfa4ZD
	 eyD6Zy4UXcOJ/PTSVnCB5pZirbAKMda1HSSepIL3QEJfhraQDJ5SEZaRmUDC2M0ArWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138219;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=1VT8l6A3gSkqVBrP2eGDuCJBZxZy/s0ywHYEvNzvQ3k=;
	b=kKVv5OUrniST1LgnlqBnSADCgSdns9L1L8uDLlQePfB1vr1Zb9o9Ww0+zFSH6nXZAqSL
	 IMVAdqpLjYQoEz1OKd85C41Re8/OrOM+HJNetpXvT+A77tiHkRWtVZNLx9mBgSyeHc97q
	 20Hu5NwL9QRdlCMGi1EHzlrpYpqRexU6t3WoY1NvAUkRObAb1DidD5m74Hq++aY56oMLl
	 RBa6OQIk2HRa/TDfgBVTFiY+wA+DprLrr/se9Xx1anMs+MGHOjAtUnY6ebb80kHBsI7e5
	 m7fNTDBOVkLq20HAX9S7cU9iLKVGZSCVnwwxB1hJ7tQ5nmSvLpdw2rUyM/+aKwcPngA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=FJANb3pS;
	arc=none smtp.remote-ip=220.197.31.7
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B24C606A31D;
	Sun, 13 Dec 2026 05:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B24C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=FJANb3pS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=1V
	T8l6A3gSkqVBrP2eGDuCJBZxZy/s0ywHYEvNzvQ3k=; b=FJANb3pScsUBpISc+3
	RGP+dfJ+RlCXi9GSDJE9xvQjUYyJNOoImd9k9hWPIonAzpjezn7YdV6Gyjqdj+Rz
	Ku68yrFkSiAGXdMOHcOtP6ZEIqBnMkmNq4Bs1LNMDdKyzsor8boYCF/DZoJVunKD
	EYL3dmqrvEKCHCQVjV9vnO84o=
Received: from pbo.. (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PikvCgB3FOoAJx5r0BJAFQ--.43167S2;
	Sun, 13 Dec 2026 13:02:57 +0800 (CST)
From: Zizhen Liu <pointerliu@126.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: linux-usb@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] net: usb: sr9800: reject endpoints with maxpacket <= 1 to avoid divide-by-zero
Date: Sun, 13 Dec 2026 13:02:56 +0800
Message-Id: <20261213050256.2613589-1-pointerliu@126.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212140547.1554861-1-pointerliu@126.com>
References: <20261212140547.1554861-1-pointerliu@126.com>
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
X-CM-TRANSID:PikvCgB3FOoAJx5r0BJAFQ--.43167S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUb6wZDUUUU
X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBqwIss2seJwJZewAA3E

Sorry, I accidentally dropped the "Signed-off-by:" prefix on the final
trailer line of this patch. Marking this v1 as changes-requested and
will send a proper v2 after the 24h repost window.

pw-bot: changes-requested

