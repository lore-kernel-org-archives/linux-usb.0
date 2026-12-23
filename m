Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798065150;
	b=FbwTQeRqaRaUEl0CbkvUFyQqncupjrxkr4GoObw3TDaqzR5PXoQPdgxiONw81YiG+3wY
	 //gkTIv4QRncnO+5AvSS9728izjmwX4YU3RzfURdxIM3Ys3VEni4GWho2Twz3/Fu4n4P6
	 pFBNVtl2E0wtzWK78+h1rtxuvqFB5ySlUr2e4DoIEV46rxCzJnDK0qDHJnYb/6CarV/af
	 L95W8nGupvGAUJK4JI9STWsYDyqd7dwrfHmkU5IO+FWG1FI56iL1FbeuPz5Ra+WdDZmKn
	 oCiQwFslmzpowwMSPZ9L4h8ImTVIMqvdNktxUyEsn95jgPtMSK6+lE+mOsluhqdQk2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798065150;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=z9KBEbJw82CF4+SUWeJz1vm8LJfSzliOYX2g3r9nb24=;
	b=XYcr0rAk6tXr0CMpA23Om4gFid5fpg81+kTsXtTagvEpQPiMM2M59TfLRVwAemAEKIfM
	 McU7F6yhrcqWah006OuOHnncfBx6QcAgpj6WKZrgamL8gesyKwDjtt+kMe4ujrUevw0pA
	 L2AicyHEYAzzZrPepVEK9X5JpPW0z5LnjnCsKILQwxwlZklKgmNOMDEgwqNCXRWPDXvFV
	 oVxUzPpRalwglvKZ5n2boPb3dKlSOC2pJqByjLYRMf+2MyPEfh1Hvoj8xPGVdi4sB4th2
	 n/gNM/VjKBAKXEp+X08nlITaXz0rA9nBnG88YP8fqIDJ6nUyFRYfCdC5Vi4Se/DW30g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YaxCR2XM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C927606A31A
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 22:32:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YaxCR2XM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798065150;
	b=ol7eyOC3nMHHqCkGDJ6Q2vVv6Xq87M0HjeOh9ic6Q4nG9ExNyLhM2g3LbJ1GoIDBFTXv
	 SRJvkv4/3SQO5HRRNqsI4vu1D1aLWeSiELqiBEEPEAo8pgqUvksZrc4Yw62xtPo8bgCH4
	 8aKywukKSNZqf2JAS4wz32eB7cZPAl8jNaY9Tu83MZluoSkUiv5sqTjFnGTW1iBpOkgxw
	 6k+w+qLDP+JAcFkgKfqZwo3iSkAnwBJjVkWTvYzptFnu+yOCkhV2oY5xzU0paZIRTiSqq
	 umUTJ0yXaM2+P5wFv7OhMtYJH9kQxTXvfSTkprd9BBZBv4x75u2mGFlE2fsUPCC/H4A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798065150;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=z9KBEbJw82CF4+SUWeJz1vm8LJfSzliOYX2g3r9nb24=;
	b=lB9J6g0tJzhORuaLeeA9zn0g3KztJCrFlVzwwRsrjekqxhoLr8g1oZokiybB2Aa7Wnrl
	 HN9l8KLis9cuPPYrLiSHHG8AyPpOG4UyIjztJVVvtuqC2MTZqxnL67wCi46OveiFm0Z/Q
	 L0+W+Bt3BjIr90x6pzmCV6iZiLeiMvp7/0L9jJtBl/mQOslvm3QG5uZ8PJRl+kQMd5tsi
	 bTa7dDomRGnkV/3Z7C+u1nEfLJ3fH0D2Y27dUjjZBAjHz1WZE5ql/Lu7n3sJkNpWz2vfo
	 u/+ae8jGCptcnfCSsH+bQelUVX2d+b/1tHPlil45GXY4Zg3HKZmqnyyL4yudiyv+grw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 82D081F000D9;
	Wed, 23 Dec 2026 22:32:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798065150;
	bh=z9KBEbJw82CF4+SUWeJz1vm8LJfSzliOYX2g3r9nb24=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=YaxCR2XMeH+MoFpE16/y39dXuFisxSi3ejIbIfQsV67MQmQT5zgeKyac9DItpiXgD
	 s/2oRqtR80tO44yB8Ax0XM3lQGGxN+ylj8liNBEsGGm8rxae7vgTXMr+cpSxJKplfM
	 UUQkBK9YFb0BPS1a7zUE627lSy982MU0FnV7Jx0KwxEHVd9KTGUmTxqe7m0EDbvSTl
	 q5028uWAmwPQgen5h5WDmH5qqxYNxC1ctsvKOaLJ7T84s10mGWsfBYBSBAmK2NtX14
	 Izu4dnBiz8xTJ3V8OoW+QL5BqZFNm8y68G7c0VBSoC5wFuOPuKBTRV2avurlGXLO8q
	 1VJihO2HFOcfA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F2176571B4;
	Wed, 23 Dec 2026 22:32:28 +0000 (UTC)
From: Stephan Botes via B4 Relay <devnull+stephanbotesIT.proton.me@kernel.org>
Date: Thu, 24 Dec 2026 00:31:40 +0200
Subject: [PATCH v2] usb: core: config: use corrected values for
 wBytesPerInterval limit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261224-b4-usb-config-wbytes-v2-1-511149e025f7@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMMQ6DMAxA0atEnmsJrMDQq1QMJDjgDqGKSaFC3
 L0Bxjf8v4NyElZ4mh0Sf0VljgX0MOCnPo6MMhQDVdTWRBadxawO/RyDjLi638KKPti6b9mGphq
 gpJ/EQbZr++pua3Zv9sv5guP4A+dXdo54AAAA
X-Change-ID: 20261224-b4-usb-config-wbytes-cf41a6e4f50d
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, Stephan Botes <stephanbotesIT@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798065147; l=3024;
 i=stephanbotesIT@proton.me; s=20261224; h=from:subject:message-id;
 bh=lh6Od0RxAju0g1x6+FJwQVhKekh+leEU4PgWhiivLSA=;
 b=Y1UHkHxp560Q96dw/yB56lKdWExrhVoi9CYdJH21Ne/zEnfkfz5tiejk4EXw9Uow2SZpjl5W/
 hM1iz3sZcKEBooGU7ADhUoLGkmZr8VbcT1w+veYIdjQrKfhr67jgcYH
X-Developer-Key: i=stephanbotesIT@proton.me; a=ed25519;
 pk=XUek6CHQQaU78CegTfAWR3nrH3ed61JxgQCLVIR+7qE=
X-Endpoint-Received: by B4 Relay for stephanbotesIT@proton.me/20261224 with
 auth_id=1984
X-Original-From: Stephan Botes <stephanbotesIT@proton.me>
Reply-To: stephanbotesIT@proton.me
Content-Transfer-Encoding: 7bit

From: Stephan Botes <stephanbotesIT@proton.me>

usb_parse_ss_endpoint_companion() stores corrected bMaxBurst and
bmAttributes values in ep->ss_ep_comp when a device reports values that
are out of range, but then calculates the wBytesPerInterval limit from
the raw descriptor. The limit can therefore be larger than what the
endpoint is able to transfer, and an excessive wBytesPerInterval is
accepted.

On interrupt IN endpoints, where a wBytesPerInterval smaller than
wMaxPacketSize is replaced by the limit, the result can also be zero:
with wMaxPacketSize = 1024 and bMaxBurst = 63 the limit is 65536, which
is truncated to 0 by cpu_to_le16().

desc used to point to the stored copy of the descriptor, so the
corrected values were used. This was lost when the
usb_host_ss_ep_comp structure was removed. Calculate the limit from
ep->ss_ep_comp again. Nothing changes for descriptors whose values are
in range.

The problem was found by static review with Antigravity, an AI coding
assistant. The fix and this changelog were revised with Claude Opus 5.6.

Fixes: 842f16905dfc ("USB: remove the usb_host_ss_ep_comp structure")
Signed-off-by: Stephan Botes <stephanbotesIT@proton.me>
---
The old and new versions of the function were tested in a userspace
harness with ASan and UBSan. The new version no longer gives 0
in the case described in the changelog, and results are the same for all
in-range descriptors tried. drivers/usb/core/ in usb-next builds without
warnings (x86_64 defconfig, gcc 16, W=1). Not tested on hardware.
---
Changes in v2:
- Send as a proper patch email.
- Drop patches 1/3 and 2/3. Patch 1/3 did not change which descriptors
  are rejected. Patch 2/3 claimed a zero bLength could stall the eUSB2
  loop, but usb_parse_configuration() already rules that out.
- Drop the U16_MAX clamps, which had no effect.
- Correct the description and add a Fixes tag.
- Link to v1: https://lore.kernel.org/r/_tQCVIlaUKxO7vj87uyr9xSpUc1glwDccBxoAMfidnhCMCwAIPPLRLJlWF-uT0dy77z3CEpFVzQ7woBTwI60BInCX4KvdMmwYWZCntofo2s=@proton.me
---
 drivers/usb/core/config.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/core/config.c b/drivers/usb/core/config.c
index 0e79b7f8a..2f031ea6a 100644
--- a/drivers/usb/core/config.c
+++ b/drivers/usb/core/config.c
@@ -170,12 +170,12 @@ static void usb_parse_ss_endpoint_companion(struct device *ddev, int cfgno,
 	}
 
 	if (usb_endpoint_xfer_isoc(&ep->desc))
-		max_tx = (desc->bMaxBurst + 1) *
-			(USB_SS_MULT(desc->bmAttributes)) *
+		max_tx = (ep->ss_ep_comp.bMaxBurst + 1) *
+			(USB_SS_MULT(ep->ss_ep_comp.bmAttributes)) *
 			usb_endpoint_maxp(&ep->desc);
 	else if (usb_endpoint_xfer_int(&ep->desc))
 		max_tx = usb_endpoint_maxp(&ep->desc) *
-			(desc->bMaxBurst + 1);
+			(ep->ss_ep_comp.bMaxBurst + 1);
 	else
 		max_tx = 999999;
 	/*

---
base-commit: 190437dbf86ed6ae20b8d57d45f9c559c49abfe9
change-id: 20261224-b4-usb-config-wbytes-cf41a6e4f50d

Best regards,
--  
Stephan Botes <stephanbotesIT@proton.me>


