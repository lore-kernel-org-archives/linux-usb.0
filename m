Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796034898;
	b=ozRLLc6nA6wzMk3NbBiHdB87JPiRCdxkD3NpEHWvlL0iHS9VOEB7svJ7/Ont3Es5GIVj
	 1waJI6SvSM8qBHD3r7x2X16DP7vMvNWQawZAWvbGaAhXm5a2jidUmEB4CL/RG3ppT3aKZ
	 2wSX99iOQA/8QsMQl1E9GO/Z6rHPfFXNWjj5QFdAzLIz0hr5x7pAGElvDmSZJhWvv3igd
	 aEk/mnYEZBm5sjAvZqNN40RrtHEcw3jwDhgbFHsVwhTgiN4GrWLBy1f/MmLLFvagBhr6p
	 gD05NxNXDEcl8Hbh67N6R/12iZKqF3TS+UtT629idvEC3UDD5Eo4ShCTelos7u04RfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034898;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=aIUKe5Cv+2XZriBQKoha2B6h/p8yvdV4xpZGU/n3Ov8=;
	b=yF/X6w1YYI5cfILn/E+tOeb2IbmMa87dqLLjN+VKPM3g+VVaKBKM2gBlM3YMCES/0cjT
	 0VdoNDd/gBBkmttasK3Mu8bqivFPt+n7dNnSql8Zw6rbfG/+hyaYvmOI3rXZbhXTf9qI5
	 hf7r45WwjODxTFo50W1RojLSBRWgXEgNzD++2VHNNcxuZiCF8etHOjGP72+qt+UtVu7Xm
	 wvnr8cHghUbY6BldUbwLPWqu2asqXaxJlTDq8wkX/YulKBU29tWnRhZ0lULLQzea0gbjk
	 6Qzu6jfxR6PcMonFp6dG2krCBClx81obaaqT4wyyHVl8PRsNaBoaTdpVTlDcpVFILew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GQLIxHUm;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA57A606A32C;
	Mon, 30 Nov 2026 10:34:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA57A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GQLIxHUm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=aI
	UKe5Cv+2XZriBQKoha2B6h/p8yvdV4xpZGU/n3Ov8=; b=GQLIxHUmgpg6jKLCUk
	uyjnLpC9av59SAT1qL8dhNDRiMz5cfYL2cUeDVfslgAyWVAhRVbiXf4Xk9qtBobL
	854mEa7KWqYgmAMjTjbL8aoPh6W+6FSwvA4bgp6j5NwQYMLUBAw9mUx2Jj0CE+LT
	N2JS6totoYc7tN1yfIeOxLh50=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3l4A_UQ1rMHsJLg--.4739S3;
	Mon, 30 Nov 2026 18:34:40 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] usb: gadget: r8a66597-udc: recheck ep->queue after reacquiring lock
Date: Mon, 30 Nov 2026 18:34:38 +0800
Message-ID: <20261130103438.1384118-2-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130103438.1384118-1-zihengw03@163.com>
References: <20261130103438.1384118-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wD3l4A_UQ1rMHsJLg--.4739S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7CrW5Zr1fCFW5Jr4DtF48tFb_yoW8JFy3pF
	WUWFW5Aw48JryvvFy8GwnxZFW5ZrZayrW7GFWxt3W2vFn8X3yDZr4Utw1FgF9rAF95Zr42
	9rn8K39ayrZ7u3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jHlksUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7gCC0msNUUCYbgAA3-

In transfer_complete(), restart is computed from !list_empty(&ep->queue)
before dropping ep->r8a66597->lock for usb_gadget_giveback_request().
While unlocked, the completion callback or a concurrent r8a66597_dequeue()
can empty ep->queue while ep->ep.desc remains set, causing
get_request_from_ep() to pass a bogus pointer to start_packet().

Recheck !list_empty(&ep->queue) after reacquiring ep->r8a66597->lock.

Found by LLM-assisted static analysis and runtime-tested in QEMU+KASAN
(null-ptr-deref Oops in start_packet() before the fix; 0 findings after).

Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/usb/gadget/udc/r8a66597-udc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/udc/r8a66597-udc.c b/drivers/usb/gadget/udc/r8a66597-udc.c
index 469075b06..9e65a5dd9 100644
--- a/drivers/usb/gadget/udc/r8a66597-udc.c
+++ b/drivers/usb/gadget/udc/r8a66597-udc.c
@@ -925,7 +925,7 @@ __acquires(r8a66597->lock)
 	usb_gadget_giveback_request(&ep->ep, &req->req);
 	spin_lock(&ep->r8a66597->lock);
 
-	if (restart) {
+	if (restart && !list_empty(&ep->queue)) {
 		req = get_request_from_ep(ep);
 		if (ep->ep.desc)
 			start_packet(ep, req);
-- 
2.43.0

