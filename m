Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929308;
	b=mqwKyAHsDokcRIMZNaKh/5+t7BfIIwKY3uXuhko6Y6Skgi/V7rWDDzp90PBm7ekjvZOq
	 lQ5jIH1jMRtRr6untBsRKxn9ssItYcJnPlszpM59k1jkFs0N+wvnEHwBE4poorWTWp655
	 u6MKbj65PfTyqoRjlbTXZDD0iQ9MZ9BBTUSvP7tK3fqIydEfzdmJ5Bz0fpKCTJnt7vqhE
	 StdJ9FKXaAh0vXpiilocxw99kH71WYHjG1b+uocZxWhITi83nW50gQaa9Lu1lHRGHVboJ
	 tYKMraycB3foJ/uc6KUuJDrsc5E1EnUQpvWJTX6tfR/YUJedemOvhgragSIjn717R4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4RtsTc2O/+SSZeITkb+PSqQNX9dYEfLGxpnnQZRhlzk=;
	b=fLx2RNIwZQ1kAgi6qNjcBRRI7LzvIC3es8Hzk96ikbHfKrdTXkeO4JlKgK3AhNl/xBv5
	 n+TzXMWnuwnQWgP8OmOXOOiqOi7NJH6/nNQcKxU5opjYc2JZA5kWd+25FgwVnPYp4i3AL
	 MX5B3xBgUkyRQxrBf70sE1Q/JzhLUxxa/sYFVAd5uY7tUYb0E3jyZTPViavBI3LyY3f/+
	 LlxND3Zkhd7qZnX6ma/NPNQCCSK6y+9/GHwA3cVcq90govGv8G16A3OMbXkrvL/y3GNTF
	 4VbhNjMyomPrbQmEZ96pFDhcmRRezBBK8tdKmyfvU3pvo2sOsB+6mxHBwx6RxSCcAyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=icf0wog5;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90825606A333
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 08:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90825606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=icf0wog5
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f59c999af7so4549815ad.2
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 00:48:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797929307; x=1798534107; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4RtsTc2O/+SSZeITkb+PSqQNX9dYEfLGxpnnQZRhlzk=;
        b=icf0wog5IfTHcUkquHb/km6bNeFEpDF3IKwNTKSx57HccIQlXuIEr5NR9g939nxLs9
         +v1u2frdjlO8pJtMRjYT6sNEsJiaRuMPcGJYJ1LnrPMj/QdKWsmjojUqcxJGBtLCnA9G
         3jN64MeXvGQ6PUv4A+HjaraG3PlTAbo7lBm1OEX5Jbvc2suWZ5UMTszkuNrT1Zo6OaJ9
         46x6WFWmPFwi3+iW8GBwPUsIQKCG1G2eqYvJE88gWjxb6sFMCYUB0/IW1TIwY9bN5UwR
         kli/bZCgUUbXkqrM7R0t77wKI77Cyh5Tf00LWzNjbRIFc5dCQaNkQDWW55NIz5SNXLQS
         ayGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929307; x=1798534107;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4RtsTc2O/+SSZeITkb+PSqQNX9dYEfLGxpnnQZRhlzk=;
        b=vmTCt0wbN1EP1YfpVUz+Vd0d3GS4hL34CfbfuoLoAxY3+RZmYCbwdUrgbTsmrpKwHU
         gu3ykhFvXbjXksu/SUCFARs/jjuDQXKWd2n848PPX3wlwbM5HksCHoKCJ3HNYLNJoFRT
         dAaPce++pA3tLZK2ihdEPQDWzZfsyvWoah7RyPOStpXmN4cEq7PnUEV2dyXLSO1quTMD
         o1OOIEhsId4ZTMdFfN/wyZTAQ//ckPsaBjwBwYvNTzR/vasLKPEFc/wsBeS9vVI5BCOE
         XId6nTEkZ6IR5vXTWOHOAaS50CsDtCfFLWj5JnJ3Nj2UJ5wrW9pERi4vKLcJtcUltoq1
         3ERw==
X-Forwarded-Encrypted: i=1; AL+hErFVBz6hyjA0PXFSFcVKHY3VzCLY1pdHan11ZTbRSHtgEF9lwcqVaThznRZby0kJIQ76AqCfC373wtc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtqd+l58I9P2aZsnnDcS2c2Pw2f9LImy8BnP5bcVDz+hyJbASb
	33zMTVZwHBNERl8MHjyxo26GzlCd20lWhWWJRndcqM1YeD1Af+8NRlp5HO2X9NnDeNAT9Q==
X-Gm-Gg: AZFdTZfHsRL/IZUAFKPPp6uxnoS8yWFVcEcfNR4g64T52/O1L35zlHFEWUjdJGmsYGh
	R5TFH/pnNxlbRPugXoe4OAtfaL/DpTtkBkTWEE0j9A2SntW0j7HHEV52+nyEJtFuB7/0CUgUCp8
	9wmkLpLuREmzIDo7vpkSEw8m2xyZV1BEu1gp8M2G9g00Cv3+DQQrLiIDusu5vPxHiQbhDnx2wRK
	cqNdtxXCFjw1kqnoFBRoj7Fdzv3WBYC6kosIZyFcpbzHqqIpr+c5Thyp/pDBxfwUtYrJgEbAMTC
	kuj/ZB1fYtqnMYxqR08rWmyHEi60j1xA6Vk9H1Tz+9JLf+CgQ9B5iIlq1ia6elWbZzgCjI5k+Qw
	WUihKEvDDsmLxg11iNm9/oB/4RPqaMQmRe2DhPDupkDqppnLk8NNC1Rrod0QInoVL+NHmfEBtvC
	mdx1LLG6/7YSuF4Vyg/vR3smMA2Jd8ClPDCBSUjoOVFtY5CecUspHqyOuMEk+CViUDFvq/LWBBK
	t4/ihrjwP+0pyTNtkpveSmIPwTQ6WuDLIaizsqZA428DUHb215rdbQRJh3cWW8j/nLCj/dWkvvB
	9TIjdHPwFoGF7/qMLQ2p35n7JsHx/nlKM3HmmWlnFqpqiFG5vh94mtWoQnbA/HpGIyygjLllxAD
	6au4ipFonIUEYwM7KgyBQ9pgpvPygWbk90uJgrGISiB0k2oav51bpgdyMMc89Ti/Th6Hy
X-Received: by 2002:a17:902:cf12:b0:2f7:2ec9:b3f4 with SMTP id d9443c01a7336-2f7722e8920mr11797835ad.20.1797929306776;
        Tue, 22 Dec 2026 00:48:26 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f715e8eae9sm49963965ad.58.2026.12.22.00.48.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:48:26 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Oliver Neukum <oneukum@suse.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Simon Schippers <simon.schippers@tu-dortmund.de>,
	netdev@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 1/3] net: usb: usbnet: avoid resetting BQL queue for FLAG_AVOID_UNLINK_URBS
Date: Tue, 22 Dec 2026 16:48:14 +0800
Message-Id: <20261222084816.1993819-2-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222084816.1993819-1-shunsheng1218@gmail.com>
References: <20261222084816.1993819-1-shunsheng1218@gmail.com>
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

Commit 7ff14c52049e ("usbnet: Add support for Byte Queue Limits (BQL)")
added unconditional netdev_reset_queue() calls to usbnet_stop() and
usbnet_open(), and commit e34f0df3d81a ("usbnet: avoid a possible crash
in dql_completed()") moved the usbnet_stop() reset after
cancel_work_sync(&dev->bh_work) on the assumption that all TX URBs had
already been terminated and drained.

For FLAG_AVOID_UNLINK_URBS drivers (such as aqc111), usbnet_stop() skips
usbnet_terminate_urbs() and cancels dev->bh_work while in-flight TX URBs
can still sit on dev->txq and completed tx_done skbs can still sit on
dev->done.  Resetting BQL counters to zero in usbnet_stop() or on a
subsequent usbnet_open() causes the next TX completion processed by
usbnet_bh() -> netdev_completed_queue() -> dql_completed() (whether while
down, on reopen, on suspend, or on down-state disconnect) to hit
BUG_ON(count > num_queued - dql->num_completed) and panic the kernel.

Only call netdev_reset_queue() in usbnet_stop() when
usbnet_terminate_urbs() actually ran, and skip netdev_reset_queue() in
usbnet_open() for FLAG_AVOID_UNLINK_URBS drivers (alloc_netdev_mqs()
already initializes DQL before registration, and continuous DQL accounting
tracks any TX URBs that survive across stop/open cycles).

The down-state disconnect BQL panic was flagged by Sashiko AI review on
v2; follow-up source inspection identified the matching usbnet_open()
reset path, and both paths were reproduced and verified in QEMU over
dummy_hcd with CONFIG_BQL=y (no physical aqc111 hardware tested).

Fixes: 7ff14c52049e ("usbnet: Add support for Byte Queue Limits (BQL)")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
 drivers/net/usb/usbnet.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/net/usb/usbnet.c b/drivers/net/usb/usbnet.c
index 5f39e54cca..c5ad05b801 100644
--- a/drivers/net/usb/usbnet.c
+++ b/drivers/net/usb/usbnet.c
@@ -839,6 +839,7 @@ int usbnet_stop(struct net_device *net)
 	struct usbnet		*dev = netdev_priv(net);
 	const struct driver_info *info = dev->driver_info;
 	int			retval, pm, mpn;
+	bool			terminate_urbs;
 
 	clear_bit(EVENT_DEV_OPEN, &dev->flags);
 	netif_stop_queue(net);
@@ -862,7 +863,8 @@ int usbnet_stop(struct net_device *net)
 				   info->description);
 	}
 
-	if (!(info->flags & FLAG_AVOID_UNLINK_URBS))
+	terminate_urbs = !(info->flags & FLAG_AVOID_UNLINK_URBS);
+	if (terminate_urbs)
 		usbnet_terminate_urbs(dev);
 
 	usbnet_status_stop(dev);
@@ -885,7 +887,8 @@ int usbnet_stop(struct net_device *net)
 	timer_delete_sync(&dev->delay);
 	cancel_work_sync(&dev->kevent);
 
-	netdev_reset_queue(net);
+	if (terminate_urbs)
+		netdev_reset_queue(net);
 
 	if (!pm)
 		usb_autopm_put_interface(dev->intf);
@@ -958,7 +961,8 @@ int usbnet_open(struct net_device *net)
 	}
 
 	set_bit(EVENT_DEV_OPEN, &dev->flags);
-	netdev_reset_queue(net);
+	if (!(info->flags & FLAG_AVOID_UNLINK_URBS))
+		netdev_reset_queue(net);
 	netif_start_queue (net);
 	netif_info(dev, ifup, dev->net,
 		   "open: enable queueing (rx %d, tx %d) mtu %d %s framing\n",
-- 
2.43.0

